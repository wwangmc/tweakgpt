#import <Foundation/Foundation.h>

%hook GPTRootViewController

- (void)toSendBack{
    // dispatch_async(dispatch_get_main_queue(), ^{
    NSLog(@"hook gptlog success");       
    // });
}

- (BOOL)isActived{
    NSLog(@"hook gptactive success");
    return YES;
}
%end
%hook __NSDictionaryM

- (void)setObject:(id)obj forKey:(id<NSCopying>)key {

    // 只拦 lumtestIp 且 value 为 nil 的情况
    if (obj == nil && key) {

        if ([(NSString *)key isEqualToString:@"lumtestIp"]) {

            NSLog(@"[Hook] Block nil insert for key lumtestIp");

            // 什么都不做，直接返回
            return;
        }
    }

    %orig;
}

%end


// %ctor{
    
//     // 验证方法是否存在
//     Class targetClass = objc_getClass("GPTRootViewController");
//     if (targetClass) {
//         BOOL hasToGetDataTest = class_getInstanceMethod(targetClass, @selector(toGetDataTest)) != NULL;
//         BOOL hasIsActived = class_getInstanceMethod(targetClass, @selector(isActived)) != NULL;
        
//         NSLog(@"Method check - toGetDataTest: %@, isActived: %@", 
//               hasToGetDataTest ? @"YES" : @"NO",
//               hasIsActived ? @"YES" : @"NO");
//     }
// }

