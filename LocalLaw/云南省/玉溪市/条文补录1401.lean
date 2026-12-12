import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第九条（节选）　城市更新应当符合国民经济和社会发展总体规划、国土空间总体规划要求，
规划方案核对
-/
def check_bf961083adc0_9 : Rule := ⟨.planning, "城市更新", "符合", "国民经济和社会发展总体规划、国土空间总体规划要求", []⟩
theorem rule_bf961083adc0_9 (e : Evidence) :
    review check_bf961083adc0_9 e = .unmet ↔ gap check_bf961083adc0_9 e :=
  gap_iff check_bf961083adc0_9 e
example : tests check_bf961083adc0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十五条（节选）　涉及历史文化资源保护的项目，项目实施方案应当符合历史文化保护相关法律、法规要求。
规定要求核对
-/
def check_bf961083adc0_15 : Rule := ⟨.provisions, "涉及历史文化资源保护的项目，项目实施方案", "符合", "历史文化保护相关法律、法规要求", []⟩
theorem rule_bf961083adc0_15 (e : Evidence) :
    review check_bf961083adc0_15 e = .unmet ↔ gap check_bf961083adc0_15 e :=
  gap_iff check_bf961083adc0_15 e
example : tests check_bf961083adc0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十条（节选）　既有多层住宅加装电梯应当遵循民主协商、因地制宜、安全适用、风貌协调的原则。
并列原则核对
-/
def check_bf961083adc0_30 : Rule := ⟨.principles, "既有多层住宅加装电梯", "遵循", "民主协商", ["因地制宜", "安全适用", "风貌协调"]⟩
theorem rule_bf961083adc0_30 (e : Evidence) :
    review check_bf961083adc0_30 e = .unmet ↔ gap check_bf961083adc0_30 e :=
  gap_iff check_bf961083adc0_30 e
example : tests check_bf961083adc0_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十三条（节选）　市、县（市、区）人民政府统筹开发利用泉域水资源，应当遵守法律、法规的相关规定，
规定要求核对
-/
def check_aa6ea792ce09_13 : Rule := ⟨.provisions, "市、县（市、区）人民政府统筹开发利用泉域水资源，", "遵守", "法律、法规的相关规定", []⟩
theorem rule_aa6ea792ce09_13 (e : Evidence) :
    review check_aa6ea792ce09_13 e = .unmet ↔ gap check_aa6ea792ce09_13 e :=
  gap_iff check_aa6ea792ce09_13 e
example : tests check_aa6ea792ce09_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十六条（节选）　名城保护范围内的建筑体量、屋顶和天际线、外立面装饰材料、店铺的铺面、窗、围墙、门的样式和材料等应当符合保护规划要求。
规划方案核对
-/
def check_6b0a80e7f27c_16 : Rule := ⟨.planning, "名城保护范围内的建筑体量、屋顶和天际线、外立面装饰材料、店铺的铺面、窗、围墙、门的样式和材料等", "符合", "保护规划要求", []⟩
theorem rule_6b0a80e7f27c_16 (e : Evidence) :
    review check_6b0a80e7f27c_16 e = .unmet ↔ gap check_6b0a80e7f27c_16 e :=
  gap_iff check_6b0a80e7f27c_16 e
example : tests check_6b0a80e7f27c_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十三条（节选）　革命遗址的修缮，应当坚持不改变原状、最小干预的原则，
并列原则核对
-/
def check_5db6512e4cd0_23 : Rule := ⟨.principles, "革命遗址的修缮，", "坚持", "不改变原状", ["最小干预"]⟩
theorem rule_5db6512e4cd0_23 (e : Evidence) :
    review check_5db6512e4cd0_23 e = .unmet ↔ gap check_5db6512e4cd0_23 e :=
  gap_iff check_5db6512e4cd0_23 e
example : tests check_5db6512e4cd0_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
