import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第五条（节选）　市、县（区）精神文明建设指导机构统筹推进本行政区域内文明行为促进工作：（一）规划实施、指导协调、督促检查和评估通报文明行为促进工作；（二）建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关政策，协调、解决有关问题；（三）定期分析文明行为促进工作，研究群众反映集中的不文明行为，推动相关部门依法治理；（四）组织开展群众性精神文明创建活动和文明行为先进人物评选奖励等活动。
列举事项的分项归属
-/
def check_b9cd9e1204d7_5 : Rule :=
  ⟨"市、县（区）精神文明建设指导机构统筹推进本行政区域内文明行为促进工作：", .candidate, ["规划实施、指导协调、督促检查和评估通报文明行为促进工作", "建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关政策，协调、解决有关问题", "定期分析文明行为促进工作，研究群众反映集中的不文明行为，推动相关部门依法治理", "组织开展群众性精神文明创建活动和文明行为先进人物评选奖励等活动"]⟩
theorem rule_b9cd9e1204d7_5 (e : Evidence) :
    confirmed check_b9cd9e1204d7_5 e = true ↔ e.sameCase = true ∧ e.common check_b9cd9e1204d7_5.head = .yes ∧
      (∃ s ∈ check_b9cd9e1204d7_5.items, matched check_b9cd9e1204d7_5 e s = true) ∧
      (requiresAll check_b9cd9e1204d7_5.mode = true → ∀ s ∈ check_b9cd9e1204d7_5.items, accounted check_b9cd9e1204d7_5 e s = true) :=
  confirmed_iff check_b9cd9e1204d7_5 e
set_option maxRecDepth 4096 in
example : tests check_b9cd9e1204d7_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十九条（节选）　重点整治下列不文明行为：（一）携带犬只出户不牵引或者不装入犬袋、犬笼，不清除犬只排泄物；（二）乱扔垃圾，不按照规定分类投放生活垃圾；（三）在人口集中地区焚烧冥币、纸钱和纸扎物等祭祀用品；（四）攀爬、摇拽、蹬踹、踩踏城市、集镇建成区内公共绿化植物和雕塑；（五）违规停放、摆放非机动车;（六）擅自设置、撤除道路停车泊位或者设置障碍物影响道路停车泊位使用；（七）驾驶机动车随意变道、穿插、加塞、超车，不规范使用灯光、鸣喇叭；（八）开展娱乐、健身、经营、宣传等活动时产生噪音超过国家标准，干扰周围居民生活；（九）其他群众反映集中的不文明行为。
列举事项的分项归属
-/
def check_b9cd9e1204d7_29 : Rule :=
  ⟨"重点整治下列不文明行为：", .candidate, ["携带犬只出户不牵引或者不装入犬袋、犬笼，不清除犬只排泄物", "乱扔垃圾，不按照规定分类投放生活垃圾", "在人口集中地区焚烧冥币、纸钱和纸扎物等祭祀用品", "攀爬、摇拽、蹬踹、踩踏城市、集镇建成区内公共绿化植物和雕塑", "违规停放、摆放非机动车", "擅自设置、撤除道路停车泊位或者设置障碍物影响道路停车泊位使用", "驾驶机动车随意变道、穿插、加塞、超车，不规范使用灯光、鸣喇叭", "开展娱乐、健身、经营、宣传等活动时产生噪音超过国家标准，干扰周围居民生活", "其他群众反映集中的不文明行为"]⟩
theorem rule_b9cd9e1204d7_29 (e : Evidence) :
    confirmed check_b9cd9e1204d7_29 e = true ↔ e.sameCase = true ∧ e.common check_b9cd9e1204d7_29.head = .yes ∧
      (∃ s ∈ check_b9cd9e1204d7_29.items, matched check_b9cd9e1204d7_29 e s = true) ∧
      (requiresAll check_b9cd9e1204d7_29.mode = true → ∀ s ∈ check_b9cd9e1204d7_29.items, accounted check_b9cd9e1204d7_29 e s = true) :=
  confirmed_iff check_b9cd9e1204d7_29 e
set_option maxRecDepth 4096 in
example : tests check_b9cd9e1204d7_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
