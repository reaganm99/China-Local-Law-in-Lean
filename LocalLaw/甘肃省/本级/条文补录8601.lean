import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二十七条（节选）　农产品生产企业、农民专业合作经济组织以及从事农产品收购的单位和个人，对销售的无公害农产品、绿色食品、有机农产品、地理标志农产品应当进行包装，但鲜活畜、禽、水产品除外。
义务事项明示除外核对
-/
def check_f553e5b81196_27 : Rule :=
  ⟨"农产品生产企业、农民专业合作经济组织以及从事农产品收购的单位和个人，对销售的无公害农产品、绿色食品、有机农产品、地理标志农产品", .duty, "进行包装", "鲜活畜、禽、水产品"⟩
theorem rule_f553e5b81196_27 (e : Evidence) :
    (review check_f553e5b81196_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f553e5b81196_27.exception = .yes) ∧
    (review check_f553e5b81196_27 e = ordinary check_f553e5b81196_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f553e5b81196_27.exception = .no ∧ e.happened check_f553e5b81196_27.action = .yes) :=
  ⟨exception_iff check_f553e5b81196_27 e, main_iff check_f553e5b81196_27 e⟩
example : tests check_f553e5b81196_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五十二条（节选）　除法律规定的情形外，任何组织或者个人不得开拆、查阅未成年人的信件、日记、电子邮件或者其他网络通讯内容。
禁止事项明示除外核对
-/
def check_48f5db816f89_52 : Rule :=
  ⟨"任何组织或者个人", .ban, "开拆、查阅未成年人的信件、日记、电子邮件或者其他网络通讯内容", "法律规定的情形"⟩
theorem rule_48f5db816f89_52 (e : Evidence) :
    (review check_48f5db816f89_52 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_48f5db816f89_52.exception = .yes) ∧
    (review check_48f5db816f89_52 e = ordinary check_48f5db816f89_52.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_48f5db816f89_52.exception = .no ∧ e.happened check_48f5db816f89_52.action = .yes) :=
  ⟨exception_iff check_48f5db816f89_52 e, main_iff check_48f5db816f89_52 e⟩
example : tests check_48f5db816f89_52 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第十六条（节选）　禁止在黄河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库；但是以提升安全水平、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_480693c61ae8_16 : Rule :=
  ⟨"", .ban, "在黄河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库", "以提升安全水平、生态环境保护水平为目的的改建"⟩
theorem rule_480693c61ae8_16 (e : Evidence) :
    (review check_480693c61ae8_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_480693c61ae8_16.exception = .yes) ∧
    (review check_480693c61ae8_16 e = ordinary check_480693c61ae8_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_480693c61ae8_16.exception = .no ∧ e.happened check_480693c61ae8_16.action = .yes) :=
  ⟨exception_iff check_480693c61ae8_16 e, main_iff check_480693c61ae8_16 e⟩
example : tests check_480693c61ae8_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
