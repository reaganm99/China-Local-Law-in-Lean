import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十三条（节选）　主要街道两侧和重点区域的建（构）筑物外立面的建设和改造，应当符合市容环卫专项规划及有关城市风貌、市容的规范要求。
规定要求核对
-/
def check_17caea9dfeb5_13 : Rule := ⟨.provisions, "主要街道两侧和重点区域的建（构）筑物外立面的建设和改造，", "符合", "市容环卫专项规划及有关城市风貌、市容的规范要求", []⟩
theorem rule_17caea9dfeb5_13 (e : Evidence) :
    review check_17caea9dfeb5_13 e = .unmet ↔ gap check_17caea9dfeb5_13 e :=
  gap_iff check_17caea9dfeb5_13 e
example : tests check_17caea9dfeb5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十五条（节选）　城市亮化、景观设施应当符合城市规划和城市容貌标准，
标准规范核对
-/
def check_17caea9dfeb5_15 : Rule := ⟨.technical, "城市亮化、景观设施", "符合", "城市规划和城市容貌标准", []⟩
theorem rule_17caea9dfeb5_15 (e : Evidence) :
    review check_17caea9dfeb5_15 e = .unmet ↔ gap check_17caea9dfeb5_15 e :=
  gap_iff check_17caea9dfeb5_15 e
example : tests check_17caea9dfeb5_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十八条（节选）　设置路名牌、交通指示牌等标识标志，应当符合国家和省、市相关标准，
标准规范核对
-/
def check_17caea9dfeb5_18 : Rule := ⟨.technical, "设置路名牌、交通指示牌等标识标志，", "符合", "国家和省、市相关标准", []⟩
theorem rule_17caea9dfeb5_18 (e : Evidence) :
    review check_17caea9dfeb5_18 e = .unmet ↔ gap check_17caea9dfeb5_18 e :=
  gap_iff check_17caea9dfeb5_18 e
example : tests check_17caea9dfeb5_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第二十九条（节选）　招牌设置应当符合市容市貌标准和相关技术规范，
标准规范核对
-/
def check_17caea9dfeb5_29 : Rule := ⟨.technical, "招牌设置", "符合", "市容市貌标准和相关技术规范", []⟩
theorem rule_17caea9dfeb5_29 (e : Evidence) :
    review check_17caea9dfeb5_29 e = .unmet ↔ gap check_17caea9dfeb5_29 e :=
  gap_iff check_17caea9dfeb5_29 e
example : tests check_17caea9dfeb5_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第三十一条（节选）　城市环境卫生和环境卫生设施，应当符合国家规定的城市环境卫生设施建设和卫生标准。
标准规范核对
-/
def check_17caea9dfeb5_31 : Rule := ⟨.technical, "城市环境卫生和环境卫生设施，", "符合", "国家规定的城市环境卫生设施建设和卫生标准", []⟩
theorem rule_17caea9dfeb5_31 (e : Evidence) :
    review check_17caea9dfeb5_31 e = .unmet ↔ gap check_17caea9dfeb5_31 e :=
  gap_iff check_17caea9dfeb5_31 e
example : tests check_17caea9dfeb5_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第十五条（节选）　向大气排放污染物的，应当符合大气污染物排放标准，
标准规范核对
-/
def check_0af3265117b0_15 : Rule := ⟨.technical, "向大气排放污染物的，", "符合", "大气污染物排放标准", []⟩
theorem rule_0af3265117b0_15 (e : Evidence) :
    review check_0af3265117b0_15 e = .unmet ↔ gap check_0af3265117b0_15 e :=
  gap_iff check_0af3265117b0_15 e
example : tests check_0af3265117b0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第九条（节选）　餐厨废弃物收集、运输、处置设施建设，应当符合国家和行业有关标准规范。
规定要求核对
-/
def check_61bfda2ad365_9 : Rule := ⟨.provisions, "餐厨废弃物收集、运输、处置设施建设，", "符合", "国家和行业有关标准规范", []⟩
theorem rule_61bfda2ad365_9 (e : Evidence) :
    review check_61bfda2ad365_9 e = .unmet ↔ gap check_61bfda2ad365_9 e :=
  gap_iff check_61bfda2ad365_9 e
example : tests check_61bfda2ad365_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
