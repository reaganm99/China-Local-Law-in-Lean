import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第四条（节选）　户外广告设置应当符合户外广告设置专项规划和技术规范，
标准规范核对
-/
def check_4cf09c1a358b_4 : Rule := ⟨.technical, "户外广告设置", "符合", "户外广告设置专项规划和技术规范", []⟩
theorem rule_4cf09c1a358b_4 (e : Evidence) :
    review check_4cf09c1a358b_4 e = .unmet ↔ gap check_4cf09c1a358b_4 e :=
  gap_iff check_4cf09c1a358b_4 e
example : tests check_4cf09c1a358b_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三条（节选）　长港河保护应当坚持生态优先、科学规划、属地管理、损害担责的原则。
并列原则核对
-/
def check_749cfb72197b_3 : Rule := ⟨.principles, "长港河保护", "坚持", "生态优先", ["科学规划", "属地管理", "损害担责"]⟩
theorem rule_749cfb72197b_3 (e : Evidence) :
    review check_749cfb72197b_3 e = .unmet ↔ gap check_749cfb72197b_3 e :=
  gap_iff check_749cfb72197b_3 e
example : tests check_749cfb72197b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第九条（节选）　涉河相关专项规划以及涉河控制性详细规划应当符合长港河保护规划的要求。
规划方案核对
-/
def check_749cfb72197b_9 : Rule := ⟨.planning, "涉河相关专项规划以及涉河控制性详细规划", "符合", "长港河保护规划的要求", []⟩
theorem rule_749cfb72197b_9 (e : Evidence) :
    review check_749cfb72197b_9 e = .unmet ↔ gap check_749cfb72197b_9 e :=
  gap_iff check_749cfb72197b_9 e
example : tests check_749cfb72197b_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第十二条（节选）　长港河管理范围内的建设施工活动，应当符合长港河保护规划的要求。
规划方案核对
-/
def check_749cfb72197b_12 : Rule := ⟨.planning, "长港河管理范围内的建设施工活动，", "符合", "长港河保护规划的要求", []⟩
theorem rule_749cfb72197b_12 (e : Evidence) :
    review check_749cfb72197b_12 e = .unmet ↔ gap check_749cfb72197b_12 e :=
  gap_iff check_749cfb72197b_12 e
example : tests check_749cfb72197b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二十一条（节选）　在长港河管理范围内，从事餐饮、住宿、休闲、游乐、文化、体育等经营活动，应当符合长港河保护规划。
规划方案核对
-/
def check_749cfb72197b_21 : Rule := ⟨.planning, "在长港河管理范围内，从事餐饮、住宿、休闲、游乐、文化、体育等经营活动，", "符合", "长港河保护规划", []⟩
theorem rule_749cfb72197b_21 (e : Evidence) :
    review check_749cfb72197b_21 e = .unmet ↔ gap check_749cfb72197b_21 e :=
  gap_iff check_749cfb72197b_21 e
example : tests check_749cfb72197b_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第五条（节选）　餐饮服务业经营者是餐饮服务业油烟污染防治的责任主体，应当遵守相关法律法规，
规定要求核对
-/
def check_641d34ee6e63_5 : Rule := ⟨.provisions, "餐饮服务业经营者是餐饮服务业油烟污染防治的责任主体，", "遵守", "相关法律法规", []⟩
theorem rule_641d34ee6e63_5 (e : Evidence) :
    review check_641d34ee6e63_5 e = .unmet ↔ gap check_641d34ee6e63_5 e :=
  gap_iff check_641d34ee6e63_5 e
example : tests check_641d34ee6e63_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
