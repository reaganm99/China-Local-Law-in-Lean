import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第四条（节选）　城乡供水遵循统一规划、保障供水、确保安全的原则。
多项原则分项复核
-/
def check_150bbff7aa16_4 : Rule :=
  ⟨"城乡供水", "遵循", "统一规划", "保障供水", ["确保安全"]⟩
theorem rule_150bbff7aa16_4 (e : Evidence) :
    review check_150bbff7aa16_4 e = .met ↔ confirmed check_150bbff7aa16_4 e :=
  met_iff check_150bbff7aa16_4 e
example : tests check_150bbff7aa16_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第三条（节选）　本市城市市容和环境卫生管理实行集中领导、统一规划、条块结合、分区实施的原则。
多项原则分项复核
-/
def check_17f102269b67_3 : Rule :=
  ⟨"本市城市市容和环境卫生管理", "实行", "集中领导", "统一规划", ["条块结合", "分区实施"]⟩
theorem rule_17f102269b67_3 (e : Evidence) :
    review check_17f102269b67_3 e = .met ↔ confirmed check_17f102269b67_3 e :=
  met_iff check_17f102269b67_3 e
example : tests check_17f102269b67_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第十九条（节选）　山林红线保护区内的不可移动文物、遗存，由山林经营管理者会同当地文物行政管理部门，遵循山林保护和文物、遗存保护原则，
并列原则分项复核
-/
def check_3c4888a1fbf9_19 : Rule :=
  ⟨"山林红线保护区内的不可移动文物、遗存，由山林经营管理者会同当地文物行政管理部门，", "遵循", "山林保护和文物", "遗存保护", []⟩
theorem rule_3c4888a1fbf9_19 (e : Evidence) :
    review check_3c4888a1fbf9_19 e = .met ↔ confirmed check_3c4888a1fbf9_19 e :=
  met_iff check_3c4888a1fbf9_19 e
example : tests check_3c4888a1fbf9_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第十七条（节选）　政府提供场所的农贸市场，应当按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_43566d1db24d_17 : Rule :=
  ⟨"政府提供场所的农贸市场，应当", "按照", "公开", "公平", ["公正"]⟩
theorem rule_43566d1db24d_17 (e : Evidence) :
    review check_43566d1db24d_17 e = .met ↔ confirmed check_43566d1db24d_17 e :=
  met_iff check_43566d1db24d_17 e
example : tests check_43566d1db24d_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第三条（节选）　建筑垃圾管理遵循减量化、资源化、无害化和污染担责的原则，
多项原则分项复核
-/
def check_9489090903e0_3 : Rule :=
  ⟨"建筑垃圾管理", "遵循", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_9489090903e0_3 (e : Evidence) :
    review check_9489090903e0_3 e = .met ↔ confirmed check_9489090903e0_3 e :=
  met_iff check_9489090903e0_3 e
example : tests check_9489090903e0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第四条（节选）　扬尘污染防治遵循预防为主、防治结合、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_daf7360b461e_4 : Rule :=
  ⟨"扬尘污染防治", "遵循", "预防为主", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_daf7360b461e_4 (e : Evidence) :
    review check_daf7360b461e_4 e = .met ↔ confirmed check_daf7360b461e_4 e :=
  met_iff check_daf7360b461e_4 e
example : tests check_daf7360b461e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第三条（节选）　河湖管理坚持统筹规划、区域协同、综合治理、保护优先、合理利用、绿色发展的原则，
多项原则分项复核
-/
def check_1e49854159e3_3 : Rule :=
  ⟨"河湖管理", "坚持", "统筹规划", "区域协同", ["综合治理", "保护优先", "合理利用", "绿色发展"]⟩
theorem rule_1e49854159e3_3 (e : Evidence) :
    review check_1e49854159e3_3 e = .met ↔ confirmed check_1e49854159e3_3 e :=
  met_iff check_1e49854159e3_3 e
example : tests check_1e49854159e3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第三条（节选）　消防救援工作坚持中国共产党的领导，坚持人民至上、生命至上，遵循统一指挥、部门联动、快速反应、科学处置原则，
多项原则分项复核
-/
def check_352ab8a51149_3 : Rule :=
  ⟨"消防救援工作坚持中国共产党的领导，坚持人民至上、生命至上，", "遵循", "统一指挥", "部门联动", ["快速反应", "科学处置"]⟩
theorem rule_352ab8a51149_3 (e : Evidence) :
    review check_352ab8a51149_3 e = .met ↔ confirmed check_352ab8a51149_3 e :=
  met_iff check_352ab8a51149_3 e
example : tests check_352ab8a51149_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五条（节选）　淮海战役红色资源保护，坚持中国共产党的领导，坚持尊重史实、分类保护、规范管理、永续传承的原则，
多项原则分项复核
-/
def check_735915ceab09_5 : Rule :=
  ⟨"淮海战役红色资源保护，坚持中国共产党的领导，", "坚持", "尊重史实", "分类保护", ["规范管理", "永续传承"]⟩
theorem rule_735915ceab09_5 (e : Evidence) :
    review check_735915ceab09_5 e = .met ↔ confirmed check_735915ceab09_5 e :=
  met_iff check_735915ceab09_5 e
example : tests check_735915ceab09_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三条（节选）　青年发展促进工作应当坚持中国共产党的领导，坚持青年为本、统筹协调、改革创新、分类指导的原则。
多项原则分项复核
-/
def check_2dc5c7b23265_3 : Rule :=
  ⟨"青年发展促进工作应当坚持中国共产党的领导，", "坚持", "青年为本", "统筹协调", ["改革创新", "分类指导"]⟩
theorem rule_2dc5c7b23265_3 (e : Evidence) :
    review check_2dc5c7b23265_3 e = .met ↔ confirmed check_2dc5c7b23265_3 e :=
  met_iff check_2dc5c7b23265_3 e
example : tests check_2dc5c7b23265_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
