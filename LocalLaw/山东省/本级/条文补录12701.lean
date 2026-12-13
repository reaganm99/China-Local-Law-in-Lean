import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第十五条（节选）　本条例所称信息工程，是指信息网络建设、信息应用系统建设、信息资源开发、电子信息技术应用、信息基础设施建设等工程的总称。
本法规术语与完整定义的双向比对
-/
def check_e32593167a61_15 : Rule :=
  ⟨"信息工程", "信息网络建设、信息应用系统建设、信息资源开发、电子信息技术应用、信息基础设施建设等工程的总称"⟩
theorem rule_e32593167a61_15 (e : Review) :
    assess check_e32593167a61_15 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e32593167a61_15.term = .yes ∧
      ((e.description check_e32593167a61_15.meaning = .yes ∧ e.usage check_e32593167a61_15.term = .no) ∨
       (e.description check_e32593167a61_15.meaning = .no ∧ e.usage check_e32593167a61_15.term = .yes)) :=
  conflict_iff check_e32593167a61_15 e
example : tests check_e32593167a61_15 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第二条（节选）　本条例所称农业机械，是指用于农业生产及其产品初加工等相关农事活动的机械、设备。
本法规术语与完整定义的双向比对
-/
def check_cac238dd912a_2 : Rule :=
  ⟨"农业机械", "用于农业生产及其产品初加工等相关农事活动的机械、设备"⟩
theorem rule_cac238dd912a_2 (e : Review) :
    assess check_cac238dd912a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cac238dd912a_2.term = .yes ∧
      ((e.description check_cac238dd912a_2.meaning = .yes ∧ e.usage check_cac238dd912a_2.term = .no) ∨
       (e.description check_cac238dd912a_2.meaning = .no ∧ e.usage check_cac238dd912a_2.term = .yes)) :=
  conflict_iff check_cac238dd912a_2 e
example : tests check_cac238dd912a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第二条（节选）　本条例所称南水北调是指通过南水北调东线山东干线工程及其配套工程，综合利用长江水和其他水资源向受水区引水、输水、蓄水、配水的水资源调配和保障体系。
本法规术语与完整定义的双向比对
-/
def check_fc34e37477a7_2 : Rule :=
  ⟨"南水北调", "通过南水北调东线山东干线工程及其配套工程，综合利用长江水和其他水资源向受水区引水、输水、蓄水、配水的水资源调配和保障体系"⟩
theorem rule_fc34e37477a7_2 (e : Review) :
    assess check_fc34e37477a7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fc34e37477a7_2.term = .yes ∧
      ((e.description check_fc34e37477a7_2.meaning = .yes ∧ e.usage check_fc34e37477a7_2.term = .no) ∨
       (e.description check_fc34e37477a7_2.meaning = .no ∧ e.usage check_fc34e37477a7_2.term = .yes)) :=
  conflict_iff check_fc34e37477a7_2 e
example : tests check_fc34e37477a7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二条（节选）　本条例所称国有林场，是指本省行政区域内林业系统的国有林场和国有苗圃。
本法规术语与完整定义的双向比对
-/
def check_da28f18c756f_2 : Rule :=
  ⟨"国有林场", "本省行政区域内林业系统的国有林场和国有苗圃"⟩
theorem rule_da28f18c756f_2 (e : Review) :
    assess check_da28f18c756f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_da28f18c756f_2.term = .yes ∧
      ((e.description check_da28f18c756f_2.meaning = .yes ∧ e.usage check_da28f18c756f_2.term = .no) ∨
       (e.description check_da28f18c756f_2.meaning = .no ∧ e.usage check_da28f18c756f_2.term = .yes)) :=
  conflict_iff check_da28f18c756f_2 e
example : tests check_da28f18c756f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第五十二条（节选）　本条例所称学校，是指普通中小学、特殊教育学校、中等职业学校、专门学校。
本法规术语与完整定义的双向比对
-/
def check_472da91e071c_52 : Rule :=
  ⟨"学校", "普通中小学、特殊教育学校、中等职业学校、专门学校"⟩
theorem rule_472da91e071c_52 (e : Review) :
    assess check_472da91e071c_52 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_472da91e071c_52.term = .yes ∧
      ((e.description check_472da91e071c_52.meaning = .yes ∧ e.usage check_472da91e071c_52.term = .no) ∨
       (e.description check_472da91e071c_52.meaning = .no ∧ e.usage check_472da91e071c_52.term = .yes)) :=
  conflict_iff check_472da91e071c_52 e
example : tests check_472da91e071c_52 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第二条（节选）　本条例所称教育督导，是指县级以上人民政府按照管辖权限对本行政区域内教育工作依法进行的监督、检查、评估、指导等活动。
本法规术语与完整定义的双向比对
-/
def check_f565d27448f3_2 : Rule :=
  ⟨"教育督导", "县级以上人民政府按照管辖权限对本行政区域内教育工作依法进行的监督、检查、评估、指导等活动"⟩
theorem rule_f565d27448f3_2 (e : Review) :
    assess check_f565d27448f3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f565d27448f3_2.term = .yes ∧
      ((e.description check_f565d27448f3_2.meaning = .yes ∧ e.usage check_f565d27448f3_2.term = .no) ∨
       (e.description check_f565d27448f3_2.meaning = .no ∧ e.usage check_f565d27448f3_2.term = .yes)) :=
  conflict_iff check_f565d27448f3_2 e
example : tests check_f565d27448f3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第八十条（节选）　本条例所称电竞酒店，是指通过设置电竞房向消费者提供电子竞技娱乐服务的新型住宿业态，包括所有客房均为电竞房的专业电竞酒店和利用部分客房开设电竞房区域的非专业电竞酒店。
本法规术语与完整定义的双向比对
-/
def check_bb709dcc5de3_80 : Rule :=
  ⟨"电竞酒店", "通过设置电竞房向消费者提供电子竞技娱乐服务的新型住宿业态，包括所有客房均为电竞房的专业电竞酒店和利用部分客房开设电竞房区域的非专业电竞酒店"⟩
theorem rule_bb709dcc5de3_80 (e : Review) :
    assess check_bb709dcc5de3_80 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bb709dcc5de3_80.term = .yes ∧
      ((e.description check_bb709dcc5de3_80.meaning = .yes ∧ e.usage check_bb709dcc5de3_80.term = .no) ∨
       (e.description check_bb709dcc5de3_80.meaning = .no ∧ e.usage check_bb709dcc5de3_80.term = .yes)) :=
  conflict_iff check_bb709dcc5de3_80 e
example : tests check_bb709dcc5de3_80 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五十七条（节选）　本条例所称水土保持设施，是指有水土保持功能的各类人工建筑物和人工植被。
本法规术语与完整定义的双向比对
-/
def check_30cb59a90895_57 : Rule :=
  ⟨"水土保持设施", "有水土保持功能的各类人工建筑物和人工植被"⟩
theorem rule_30cb59a90895_57 (e : Review) :
    assess check_30cb59a90895_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_30cb59a90895_57.term = .yes ∧
      ((e.description check_30cb59a90895_57.meaning = .yes ∧ e.usage check_30cb59a90895_57.term = .no) ∨
       (e.description check_30cb59a90895_57.meaning = .no ∧ e.usage check_30cb59a90895_57.term = .yes)) :=
  conflict_iff check_30cb59a90895_57 e
example : tests check_30cb59a90895_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
