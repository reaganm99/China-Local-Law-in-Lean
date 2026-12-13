import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第三十一条（节选）　市人民政府根据本条例制定具体办法。
明示办理依据和办理记录
-/
def check_c803c10c221d_31 : Rule :=
  ⟨"市人民政府", .standard, "根据本条例", "制定具体办法"⟩
theorem rule_c803c10c221d_31 (e : Evidence) :
    review check_c803c10c221d_31 e = .recorded ↔ e.scope check_c803c10c221d_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c803c10c221d_31 e = .yes ∧ e.record check_c803c10c221d_31.action = .yes ∧
      e.follows check_c803c10c221d_31.basis check_c803c10c221d_31.action = .yes :=
  recorded_iff check_c803c10c221d_31 e
example : tests check_c803c10c221d_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第四条（节选）　县级以上人民政府园林绿化主管部门按照权限，负责本行政区域内公园、绿化广场的管理工作。
授权范围和办理记录
-/
def check_6ed1ba1ef240_4 : Rule :=
  ⟨"县级以上人民政府园林绿化主管部门", .authorization, "按照权限", "负责本行政区域内公园、绿化广场的管理工作"⟩
theorem rule_6ed1ba1ef240_4 (e : Evidence) :
    review check_6ed1ba1ef240_4 e = .recorded ↔ e.scope check_6ed1ba1ef240_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ed1ba1ef240_4 e = .yes ∧ e.record check_6ed1ba1ef240_4.action = .yes ∧
      e.follows check_6ed1ba1ef240_4.basis check_6ed1ba1ef240_4.action = .yes :=
  recorded_iff check_6ed1ba1ef240_4 e
example : tests check_6ed1ba1ef240_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第九条（节选）　公路管理机构按照农村公路等级、里程、路况、交通量、养护工程预算定额及养护规范等组织编制农村公路养护计划，报有管辖权的交通运输主管部门批准。
明示办理依据和办理记录
-/
def check_a64842f22181_9 : Rule :=
  ⟨"公路管理机构", .standard, "按照农村公路等级、里程、路况、交通量、养护工程预算定额及养护规范等组织编制农村公路养护计划", "报有管辖权的交通运输主管部门批准"⟩
theorem rule_a64842f22181_9 (e : Evidence) :
    review check_a64842f22181_9 e = .recorded ↔ e.scope check_a64842f22181_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a64842f22181_9 e = .yes ∧ e.record check_a64842f22181_9.action = .yes ∧
      e.follows check_a64842f22181_9.basis check_a64842f22181_9.action = .yes :=
  recorded_iff check_a64842f22181_9 e
example : tests check_a64842f22181_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三条（节选）　市人民政府劳动保障主管部门按照管辖权限负责全市的劳动保障监察工作。
授权范围和办理记录
-/
def check_5978dd261ea6_3 : Rule :=
  ⟨"市人民政府劳动保障主管部门", .authorization, "按照管辖权限", "负责全市的劳动保障监察工作"⟩
theorem rule_5978dd261ea6_3 (e : Evidence) :
    review check_5978dd261ea6_3 e = .recorded ↔ e.scope check_5978dd261ea6_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5978dd261ea6_3 e = .yes ∧ e.record check_5978dd261ea6_3.action = .yes ∧
      e.follows check_5978dd261ea6_3.basis check_5978dd261ea6_3.action = .yes :=
  recorded_iff check_5978dd261ea6_3 e
example : tests check_5978dd261ea6_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十二条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_01f462d4213f_52 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_01f462d4213f_52 (e : Evidence) :
    review check_01f462d4213f_52 e = .recorded ↔ e.scope check_01f462d4213f_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_01f462d4213f_52 e = .yes ∧ e.record check_01f462d4213f_52.action = .yes ∧
      e.follows check_01f462d4213f_52.basis check_01f462d4213f_52.action = .yes :=
  recorded_iff check_01f462d4213f_52 e
example : tests check_01f462d4213f_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第六条（节选）　城市轨道交通运营单位依照本条例对城市轨道交通运营秩序和环境卫生实施监督管理。
明示办理依据和办理记录
-/
def check_eb030e4753ed_6 : Rule :=
  ⟨"城市轨道交通运营单位", .standard, "依照本条例", "对城市轨道交通运营秩序和环境卫生实施监督管理"⟩
theorem rule_eb030e4753ed_6 (e : Evidence) :
    review check_eb030e4753ed_6 e = .recorded ↔ e.scope check_eb030e4753ed_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb030e4753ed_6 e = .yes ∧ e.record check_eb030e4753ed_6.action = .yes ∧
      e.follows check_eb030e4753ed_6.basis check_eb030e4753ed_6.action = .yes :=
  recorded_iff check_eb030e4753ed_6 e
example : tests check_eb030e4753ed_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第六条（节选）　殡葬行业协会按照章程开展活动，维护行业、会员的合法权益，发挥行业自律作用，提高殡葬行业服务水平，促进殡葬事业健康发展。
明示办理依据和办理记录
-/
def check_db227fe0cec8_6 : Rule :=
  ⟨"殡葬行业协会", .standard, "按照章程", "开展活动，维护行业、会员的合法权益，发挥行业自律作用，提高殡葬行业服务水平，促进殡葬事业健康发展"⟩
theorem rule_db227fe0cec8_6 (e : Evidence) :
    review check_db227fe0cec8_6 e = .recorded ↔ e.scope check_db227fe0cec8_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db227fe0cec8_6 e = .yes ∧ e.record check_db227fe0cec8_6.action = .yes ∧
      e.follows check_db227fe0cec8_6.basis check_db227fe0cec8_6.action = .yes :=
  recorded_iff check_db227fe0cec8_6 e
example : tests check_db227fe0cec8_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十三条（节选）　加强对高新区项目的扶持，高新区内获得国家、省、市资金扶持的项目，高新区按照相应比例予以资金匹配。
明示办理依据和办理记录
-/
def check_fbb5fd33cf3d_13 : Rule :=
  ⟨"加强对高新区项目的扶持，高新区内获得国家、省、市资金扶持的项目，高新区", .standard, "按照相应比例", "予以资金匹配"⟩
theorem rule_fbb5fd33cf3d_13 (e : Evidence) :
    review check_fbb5fd33cf3d_13 e = .recorded ↔ e.scope check_fbb5fd33cf3d_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fbb5fd33cf3d_13 e = .yes ∧ e.record check_fbb5fd33cf3d_13.action = .yes ∧
      e.follows check_fbb5fd33cf3d_13.basis check_fbb5fd33cf3d_13.action = .yes :=
  recorded_iff check_fbb5fd33cf3d_13 e
example : tests check_fbb5fd33cf3d_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
