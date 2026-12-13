import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十三条（节选）　对重要的不同意见应当在报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_e40e3e9871ba_43 : Rule :=
  ⟨"对重要的不同意见应当", .occasion, "在报告中予以说明"⟩
theorem rule_e40e3e9871ba_43 (e : Evidence) :
    (review check_e40e3e9871ba_43 e = .matched ↔
      e.scope check_e40e3e9871ba_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_e40e3e9871ba_43.conduct = .yes ∧ e.qualification check_e40e3e9871ba_43.aspect check_e40e3e9871ba_43.conduct = .yes) ∧
    (review check_e40e3e9871ba_43 e = .wrongQualification ↔
      e.scope check_e40e3e9871ba_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_e40e3e9871ba_43.conduct = .yes ∧ e.qualification check_e40e3e9871ba_43.aspect check_e40e3e9871ba_43.conduct = .no) :=
  outcomes check_e40e3e9871ba_43 e
example : tests check_e40e3e9871ba_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十一条（节选）　公共汽车客运设施用地综合利用的收益应当用于公共汽车客运设施的建设、维护、管理及公共汽车客运运营政策性亏损补贴。
义务限定核对·用途限定
-/
def check_22902c37acd9_11 : Rule :=
  ⟨"公共汽车客运设施用地综合利用的收益应当", .purpose, "用于公共汽车客运设施的建设、维护、管理及公共汽车客运运营政策性亏损补贴"⟩
theorem rule_22902c37acd9_11 (e : Evidence) :
    (review check_22902c37acd9_11 e = .matched ↔
      e.scope check_22902c37acd9_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_22902c37acd9_11.conduct = .yes ∧ e.qualification check_22902c37acd9_11.aspect check_22902c37acd9_11.conduct = .yes) ∧
    (review check_22902c37acd9_11 e = .wrongQualification ↔
      e.scope check_22902c37acd9_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_22902c37acd9_11.conduct = .yes ∧ e.qualification check_22902c37acd9_11.aspect check_22902c37acd9_11.conduct = .no) :=
  outcomes check_22902c37acd9_11 e
example : tests check_22902c37acd9_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十五条（节选）　公墓、农村公益性墓地应当按照合理布局、严格控制、节约土地、保护生态、美化环境的原则建设。
义务限定核对·依据或标准
-/
def check_1bbf353f357e_15 : Rule :=
  ⟨"公墓、农村公益性墓地应当", .basis, "按照合理布局、严格控制、节约土地、保护生态、美化环境的原则建设"⟩
theorem rule_1bbf353f357e_15 (e : Evidence) :
    (review check_1bbf353f357e_15 e = .matched ↔
      e.scope check_1bbf353f357e_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_1bbf353f357e_15.conduct = .yes ∧ e.qualification check_1bbf353f357e_15.aspect check_1bbf353f357e_15.conduct = .yes) ∧
    (review check_1bbf353f357e_15 e = .wrongQualification ↔
      e.scope check_1bbf353f357e_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_1bbf353f357e_15.conduct = .yes ∧ e.qualification check_1bbf353f357e_15.aspect check_1bbf353f357e_15.conduct = .no) :=
  outcomes check_1bbf353f357e_15 e
example : tests check_1bbf353f357e_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十三条（节选）　业主转让或者出租物业应当将转让或者出租的有关情况告知业主委员会、物业管理委员会和物业服务人。
义务限定核对·处置对象
-/
def check_1688784fbd3c_63 : Rule :=
  ⟨"业主转让或者出租物业应当", .subjectMatter, "将转让或者出租的有关情况告知业主委员会、物业管理委员会和物业服务人"⟩
theorem rule_1688784fbd3c_63 (e : Evidence) :
    (review check_1688784fbd3c_63 e = .matched ↔
      e.scope check_1688784fbd3c_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_1688784fbd3c_63.conduct = .yes ∧ e.qualification check_1688784fbd3c_63.aspect check_1688784fbd3c_63.conduct = .yes) ∧
    (review check_1688784fbd3c_63 e = .wrongQualification ↔
      e.scope check_1688784fbd3c_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_1688784fbd3c_63.conduct = .yes ∧ e.qualification check_1688784fbd3c_63.aspect check_1688784fbd3c_63.conduct = .no) :=
  outcomes check_1688784fbd3c_63 e
example : tests check_1688784fbd3c_63 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三条（节选）　田字型基层治理应当坚持掌握民情、化解矛盾、优化服务、促进发展的定位，推动实现底数清、情况明、管得住、自治好、服务优的工作目标，构建共建共治共享的基层治理模式，提升基层治理效能，实现基层善治。
义务限定核对·原则要求
-/
def check_a6cc13ee45bf_3 : Rule :=
  ⟨"田字型基层治理应当", .principle, "坚持掌握民情、化解矛盾、优化服务、促进发展的定位，推动实现底数清、情况明、管得住、自治好、服务优的工作目标，构建共建共治共享的基层治理模式，提升基层治理效能，实现基层善治"⟩
theorem rule_a6cc13ee45bf_3 (e : Evidence) :
    (review check_a6cc13ee45bf_3 e = .matched ↔
      e.scope check_a6cc13ee45bf_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a6cc13ee45bf_3.conduct = .yes ∧ e.qualification check_a6cc13ee45bf_3.aspect check_a6cc13ee45bf_3.conduct = .yes) ∧
    (review check_a6cc13ee45bf_3 e = .wrongQualification ↔
      e.scope check_a6cc13ee45bf_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_a6cc13ee45bf_3.conduct = .yes ∧ e.qualification check_a6cc13ee45bf_3.aspect check_a6cc13ee45bf_3.conduct = .no) :=
  outcomes check_a6cc13ee45bf_3 e
example : tests check_a6cc13ee45bf_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
