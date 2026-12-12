import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十条（节选）　公园内设置水、电、燃气、通信等管线和其他市政设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_d9fef56c45ff_10 : Rule := ⟨.provisions, "公园内设置水、电、燃气、通信等管线和其他市政设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_d9fef56c45ff_10 (e : Evidence) :
    review check_d9fef56c45ff_10 e = .unmet ↔ gap check_d9fef56c45ff_10 e :=
  gap_iff check_d9fef56c45ff_10 e
example : tests check_d9fef56c45ff_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十四条（节选）　设置架空管线应当符合城乡规划和城市容貌标准，
标准规范核对
-/
def check_4ca2e7861668_14 : Rule := ⟨.technical, "设置架空管线", "符合", "城乡规划和城市容貌标准", []⟩
theorem rule_4ca2e7861668_14 (e : Evidence) :
    review check_4ca2e7861668_14 e = .unmet ↔ gap check_4ca2e7861668_14 e :=
  gap_iff check_4ca2e7861668_14 e
example : tests check_4ca2e7861668_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第四条（节选）　海岸带保护与利用管理应当遵循保护优先、节约利用、陆海统筹、严格管理、可持续发展的原则。
并列原则核对
-/
def check_305e53522c2a_4 : Rule := ⟨.principles, "海岸带保护与利用管理", "遵循", "保护优先", ["节约利用", "陆海统筹", "严格管理", "可持续发展"]⟩
theorem rule_305e53522c2a_4 (e : Evidence) :
    review check_305e53522c2a_4 e = .unmet ↔ gap check_305e53522c2a_4 e :=
  gap_iff check_305e53522c2a_4 e
example : tests check_305e53522c2a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十一条（节选）　任何单位和个人在海岸带范围内从事生产经营活动，应当符合法律、法规规定和有关标准，
标准规范核对
-/
def check_305e53522c2a_11 : Rule := ⟨.technical, "任何单位和个人在海岸带范围内从事生产经营活动，", "符合", "法律、法规规定和有关标准", []⟩
theorem rule_305e53522c2a_11 (e : Evidence) :
    review check_305e53522c2a_11 e = .unmet ↔ gap check_305e53522c2a_11 e :=
  gap_iff check_305e53522c2a_11 e
example : tests check_305e53522c2a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第三条（节选）　电动自行车的管理应当遵循依法管理、协同共治、高效便民、保障安全的原则。
并列原则核对
-/
def check_ffa451c7b02c_3 : Rule := ⟨.principles, "电动自行车的管理", "遵循", "依法管理", ["协同共治", "高效便民", "保障安全"]⟩
theorem rule_ffa451c7b02c_3 (e : Evidence) :
    review check_ffa451c7b02c_3 e = .unmet ↔ gap check_ffa451c7b02c_3 e :=
  gap_iff check_ffa451c7b02c_3 e
example : tests check_ffa451c7b02c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
