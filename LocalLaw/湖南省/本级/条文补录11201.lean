import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十条（节选）　设区的市、自治州的地方性法规须报省人民代表大会常务委员会批准后施行。
经准许或通过后的事项时序
-/
def check_fc8a9b27dd84_40 : Rule :=
  ⟨"设区的市、自治州的地方性法规须报省人民代表大会常务委员会批准后", .positive, "施行"⟩
theorem rule_fc8a9b27dd84_40 (e : Evidence) :
    review check_fc8a9b27dd84_40 e = .inOrder ↔ e.scope check_fc8a9b27dd84_40.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fc8a9b27dd84_40.before = .yes ∧ requiredOutcome check_fc8a9b27dd84_40 e = .yes ∧
      e.secondRecorded check_fc8a9b27dd84_40.next = .yes ∧ ∃ i j, e.position check_fc8a9b27dd84_40.before = some i ∧
        e.position check_fc8a9b27dd84_40.next = some j ∧ i < j :=
  order_iff check_fc8a9b27dd84_40 e
example : tests check_fc8a9b27dd84_40 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第六条（节选）　全省流域综合规划、区域综合规划和跨设区的市、自治州的江河、湖泊，以及省人民政府确认的其他重要江河、湖泊的流域综合规划、区域综合规划，由省人民政府水行政主管部门会同有关部门和有关人民政府编制，报省人民政府批准后，报国务院水行政主管部门备案。
经准许或通过后的事项时序
-/
def check_85db4955626b_6 : Rule :=
  ⟨"全省流域综合规划、区域综合规划和跨设区的市、自治州的江河、湖泊，以及省人民政府确认的其他重要江河、湖泊的流域综合规划、区域综合规划，由省人民政府水行政主管部门会同有关部门和有关人民政府编制，报省人民政府批准后", .positive, "，报国务院水行政主管部门备案"⟩
theorem rule_85db4955626b_6 (e : Evidence) :
    review check_85db4955626b_6 e = .inOrder ↔ e.scope check_85db4955626b_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_85db4955626b_6.before = .yes ∧ requiredOutcome check_85db4955626b_6 e = .yes ∧
      e.secondRecorded check_85db4955626b_6.next = .yes ∧ ∃ i j, e.position check_85db4955626b_6.before = some i ∧
        e.position check_85db4955626b_6.next = some j ∧ i < j :=
  order_iff check_85db4955626b_6 e
set_option maxRecDepth 4096 in
example : tests check_85db4955626b_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第十六条（节选）　省人民政府自然资源主管部门会同省人民政府有关部门组织编制洞庭湖生态经济区国土空间规划，报省人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_d5d34d1941fb_16 : Rule :=
  ⟨"省人民政府自然资源主管部门会同省人民政府有关部门组织编制洞庭湖生态经济区国土空间规划，报省人民政府批准后", .positive, "实施"⟩
theorem rule_d5d34d1941fb_16 (e : Evidence) :
    review check_d5d34d1941fb_16 e = .inOrder ↔ e.scope check_d5d34d1941fb_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d5d34d1941fb_16.before = .yes ∧ requiredOutcome check_d5d34d1941fb_16 e = .yes ∧
      e.secondRecorded check_d5d34d1941fb_16.next = .yes ∧ ∃ i j, e.position check_d5d34d1941fb_16.before = some i ∧
        e.position check_d5d34d1941fb_16.next = some j ∧ i < j :=
  order_iff check_d5d34d1941fb_16 e
example : tests check_d5d34d1941fb_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第五十六条（节选）　在湘江流域河道管理范围内的建设项目，建设单位应当将工程建设方案报有管辖权的河道主管机关审查同意后，方可按照建设程序履行报批手续。
经准许或通过后的事项时序
-/
def check_e44140fc931c_56 : Rule :=
  ⟨"在湘江流域河道管理范围内的建设项目，建设单位应当将工程建设方案报有管辖权的河道主管机关审查同意后", .positive, "，方可按照建设程序履行报批手续"⟩
theorem rule_e44140fc931c_56 (e : Evidence) :
    review check_e44140fc931c_56 e = .inOrder ↔ e.scope check_e44140fc931c_56.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e44140fc931c_56.before = .yes ∧ requiredOutcome check_e44140fc931c_56 e = .yes ∧
      e.secondRecorded check_e44140fc931c_56.next = .yes ∧ ∃ i j, e.position check_e44140fc931c_56.before = some i ∧
        e.position check_e44140fc931c_56.next = some j ∧ i < j :=
  order_iff check_e44140fc931c_56 e
example : tests check_e44140fc931c_56 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第十九条（节选）　在韶山风景名胜区内修建缆车、索道、具有风景名胜区徽志的标志性建筑和大型文化、体育、游乐设施等重大建设工程，项目的选址方案应当经韶山市人民政府审核，并报湘潭市人民政府林业主管部门审核同意后，报省人民政府林业主管部门核准。
经准许或通过后的事项时序
-/
def check_0810c7e216df_19 : Rule :=
  ⟨"在韶山风景名胜区内修建缆车、索道、具有风景名胜区徽志的标志性建筑和大型文化、体育、游乐设施等重大建设工程，项目的选址方案应当经韶山市人民政府审核，并报湘潭市人民政府林业主管部门审核同意后", .positive, "，报省人民政府林业主管部门核准"⟩
theorem rule_0810c7e216df_19 (e : Evidence) :
    review check_0810c7e216df_19 e = .inOrder ↔ e.scope check_0810c7e216df_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0810c7e216df_19.before = .yes ∧ requiredOutcome check_0810c7e216df_19 e = .yes ∧
      e.secondRecorded check_0810c7e216df_19.next = .yes ∧ ∃ i j, e.position check_0810c7e216df_19.before = some i ∧
        e.position check_0810c7e216df_19.next = some j ∧ i < j :=
  order_iff check_0810c7e216df_19 e
set_option maxRecDepth 4096 in
example : tests check_0810c7e216df_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
