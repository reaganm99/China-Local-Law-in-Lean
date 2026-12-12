import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第四条（节选）　传统村落的保护与利用应当坚持政府引导、村民自主、社会参与，遵循规划先行、整体保护、活态传承、合理利用、促进发展的原则。
多项原则分项复核
-/
def check_d2db3588535e_4 : Rule :=
  ⟨"传统村落的保护与利用应当坚持政府引导、村民自主、社会参与，", "遵循", "规划先行", "整体保护", ["活态传承", "合理利用", "促进发展"]⟩
theorem rule_d2db3588535e_4 (e : Evidence) :
    review check_d2db3588535e_4 e = .met ↔ confirmed check_d2db3588535e_4 e :=
  met_iff check_d2db3588535e_4 e
example : tests check_d2db3588535e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第四条（节选）　农贸市场管理遵循统一规划、规范管理、市场运作、政府扶持的原则，
多项原则分项复核
-/
def check_f239a5ad7142_4 : Rule :=
  ⟨"农贸市场管理", "遵循", "统一规划", "规范管理", ["市场运作", "政府扶持"]⟩
theorem rule_f239a5ad7142_4 (e : Evidence) :
    review check_f239a5ad7142_4 e = .met ↔ confirmed check_f239a5ad7142_4 e :=
  met_iff check_f239a5ad7142_4 e
example : tests check_f239a5ad7142_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第十九条（节选）　农贸市场内经营活动应当遵循自愿公平、诚实信用、遵纪守法、文明经营原则。
多项原则分项复核
-/
def check_f239a5ad7142_19 : Rule :=
  ⟨"农贸市场内经营活动应当", "遵循", "自愿公平", "诚实信用", ["遵纪守法", "文明经营"]⟩
theorem rule_f239a5ad7142_19 (e : Evidence) :
    review check_f239a5ad7142_19 e = .met ↔ confirmed check_f239a5ad7142_19 e :=
  met_iff check_f239a5ad7142_19 e
example : tests check_f239a5ad7142_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第四条（节选）　停车场的规划、建设和管理应当遵循市场化、法治化、智能化、便民化原则，
多项原则分项复核
-/
def check_845971afebf1_4 : Rule :=
  ⟨"停车场的规划、建设和管理应当", "遵循", "市场化", "法治化", ["智能化", "便民化"]⟩
theorem rule_845971afebf1_4 (e : Evidence) :
    review check_845971afebf1_4 e = .met ↔ confirmed check_845971afebf1_4 e :=
  met_iff check_845971afebf1_4 e
example : tests check_845971afebf1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三条（节选）　城市公共汽车客运发展坚持政府主导、统筹规划、公益为先、安全便捷、智能环保的原则。
多项原则分项复核
-/
def check_a1349aab887a_3 : Rule :=
  ⟨"城市公共汽车客运发展", "坚持", "政府主导", "统筹规划", ["公益为先", "安全便捷", "智能环保"]⟩
theorem rule_a1349aab887a_3 (e : Evidence) :
    review check_a1349aab887a_3 e = .met ↔ confirmed check_a1349aab887a_3 e :=
  met_iff check_a1349aab887a_3 e
example : tests check_a1349aab887a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第三条（节选）　巴遗址遗迹保护工作应当遵循保护为主、抢救第一、合理利用、加强管理的原则。
多项原则分项复核
-/
def check_0938bb995836_3 : Rule :=
  ⟨"巴遗址遗迹保护工作应当", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_0938bb995836_3 (e : Evidence) :
    review check_0938bb995836_3 e = .met ↔ confirmed check_0938bb995836_3 e :=
  met_iff check_0938bb995836_3 e
example : tests check_0938bb995836_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三条（节选）　文明行为促进工作实行法治与德治相结合，坚持以人为本、共建共享、系统推进、奖惩并举的原则，
多项原则分项复核
-/
def check_18b744163704_3 : Rule :=
  ⟨"文明行为促进工作实行法治与德治相结合，", "坚持", "以人为本", "共建共享", ["系统推进", "奖惩并举"]⟩
theorem rule_18b744163704_3 (e : Evidence) :
    review check_18b744163704_3 e = .met ↔ confirmed check_18b744163704_3 e :=
  met_iff check_18b744163704_3 e
example : tests check_18b744163704_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第四条（节选）　红色文化遗存保护利用必须坚持中国共产党的领导，遵循保护为主、抢救第一、加强管理、合理利用、永续传承的原则。
多项原则分项复核
-/
def check_79bd50ab3973_4 : Rule :=
  ⟨"红色文化遗存保护利用必须坚持中国共产党的领导，", "遵循", "保护为主", "抢救第一", ["加强管理", "合理利用", "永续传承"]⟩
theorem rule_79bd50ab3973_4 (e : Evidence) :
    review check_79bd50ab3973_4 e = .met ↔ confirmed check_79bd50ab3973_4 e :=
  met_iff check_79bd50ab3973_4 e
example : tests check_79bd50ab3973_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
