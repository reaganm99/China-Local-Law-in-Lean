import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四十八条（节选）　本省全国人民代表大会代表列席省人民代表大会会议或者参加由省人民代表大会常务委员会组织的视察、专题调研、执法检查等活动，就本省各方面工作提出建议、批评和意见的办理，参照本办法执行。
事项与原文指定办理方
-/
def check_3cdd77cc9c63_48 : Rule :=
  ⟨"本省全国人民代表大会代表列席省人民代表大会会议或者参加", "由省人民代表大会常务委员会组织的视察、专题调研、执法检查等活动，就本省各方面工作提出建议、批评和意见的办理，参照本办法执行", .assignment⟩
theorem rule_3cdd77cc9c63_48 (e : Evidence) :
    applyRule check_3cdd77cc9c63_48 e = result check_3cdd77cc9c63_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cdd77cc9c63_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cdd77cc9c63_48.response = .yes :=
  triggered_iff check_3cdd77cc9c63_48 e
example : tests check_3cdd77cc9c63_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十五条（节选）　收费公路的养护由公路经营者负责。
事项与原文指定办理方
-/
def check_42190a381f1e_15 : Rule :=
  ⟨"收费公路的养护", "由公路经营者负责", .assignment⟩
theorem rule_42190a381f1e_15 (e : Evidence) :
    applyRule check_42190a381f1e_15 e = result check_42190a381f1e_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42190a381f1e_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42190a381f1e_15.response = .yes :=
  triggered_iff check_42190a381f1e_15 e
example : tests check_42190a381f1e_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第十六条（节选）　省级审定通过的主要农作物品种，由省人民政府农业农村主管部门发布公告，省农作物品种审定委员会颁发审定证书。
事项与原文指定办理方
-/
def check_9b896986ddf7_16 : Rule :=
  ⟨"省级审定通过的主要农作物品种，", "由省人民政府农业农村主管部门发布公告，省农作物品种审定委员会颁发审定证书", .assignment⟩
theorem rule_9b896986ddf7_16 (e : Evidence) :
    applyRule check_9b896986ddf7_16 e = result check_9b896986ddf7_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b896986ddf7_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b896986ddf7_16.response = .yes :=
  triggered_iff check_9b896986ddf7_16 e
example : tests check_9b896986ddf7_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三条（节选）　省人民代表大会的代表，由设区的市人民代表大会选举产生。
事项与原文指定办理方
-/
def check_4d4f4eb0ccae_3 : Rule :=
  ⟨"省人民代表大会的代表，", "由设区的市人民代表大会选举产生", .assignment⟩
theorem rule_4d4f4eb0ccae_3 (e : Evidence) :
    applyRule check_4d4f4eb0ccae_3 e = result check_4d4f4eb0ccae_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d4f4eb0ccae_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d4f4eb0ccae_3.response = .yes :=
  triggered_iff check_4d4f4eb0ccae_3 e
example : tests check_4d4f4eb0ccae_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十六条（节选）　废弃的玻璃、金属、塑料、纸类、织物等，由资源化利用企业进行回收利用。
事项与原文指定办理方
-/
def check_87fdbc05e6f0_36 : Rule :=
  ⟨"废弃的玻璃、金属、塑料、纸类、织物等，", "由资源化利用企业进行回收利用", .assignment⟩
theorem rule_87fdbc05e6f0_36 (e : Evidence) :
    applyRule check_87fdbc05e6f0_36 e = result check_87fdbc05e6f0_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87fdbc05e6f0_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87fdbc05e6f0_36.response = .yes :=
  triggered_iff check_87fdbc05e6f0_36 e
example : tests check_87fdbc05e6f0_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十一条（节选）　外商投资企业工会委员会和工会主席、副主席由会员大会或会员代表大会民主选举产生，每届任期三年或五年。
事项与原文指定办理方
-/
def check_0fb94d727ff2_11 : Rule :=
  ⟨"外商投资企业工会委员会和工会主席、副主席", "由会员大会或会员代表大会民主选举产生，每届任期三年或五年", .assignment⟩
theorem rule_0fb94d727ff2_11 (e : Evidence) :
    applyRule check_0fb94d727ff2_11 e = result check_0fb94d727ff2_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fb94d727ff2_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fb94d727ff2_11.response = .yes :=
  triggered_iff check_0fb94d727ff2_11 e
example : tests check_0fb94d727ff2_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第十八条（节选）　享受最低生活保障、特困人员供养和符合条件的低收入家庭中的老年人，参加城乡居民基本医疗保险的个人缴费部分，由老年人户籍所在地县级人民政府给予补贴。
事项与原文指定办理方
-/
def check_d192356ce639_18 : Rule :=
  ⟨"享受最低生活保障、特困人员供养和符合条件的低收入家庭中的老年人，参加城乡居民基本医疗保险的个人缴费部分，", "由老年人户籍所在地县级人民政府给予补贴", .assignment⟩
theorem rule_d192356ce639_18 (e : Evidence) :
    applyRule check_d192356ce639_18 e = result check_d192356ce639_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d192356ce639_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d192356ce639_18.response = .yes :=
  triggered_iff check_d192356ce639_18 e
example : tests check_d192356ce639_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三十二条（节选）　对上列条款中规定没收的实物，由野生动物保护主管部门按有关规定处理。
事项与原文指定办理方
-/
def check_d9f667b498b0_32 : Rule :=
  ⟨"对上列条款中规定没收的实物，", "由野生动物保护主管部门按有关规定处理", .assignment⟩
theorem rule_d9f667b498b0_32 (e : Evidence) :
    applyRule check_d9f667b498b0_32 e = result check_d9f667b498b0_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9f667b498b0_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9f667b498b0_32.response = .yes :=
  triggered_iff check_d9f667b498b0_32 e
example : tests check_d9f667b498b0_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十六条（节选）　全省毒情监测分析由省禁毒委员会负责组织实施，为毒情评估提供依据。
事项与原文指定办理方
-/
def check_71629d58bdc4_16 : Rule :=
  ⟨"全省毒情监测分析", "由省禁毒委员会负责组织实施，为毒情评估提供依据", .assignment⟩
theorem rule_71629d58bdc4_16 (e : Evidence) :
    applyRule check_71629d58bdc4_16 e = result check_71629d58bdc4_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_71629d58bdc4_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_71629d58bdc4_16.response = .yes :=
  triggered_iff check_71629d58bdc4_16 e
example : tests check_71629d58bdc4_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十五条（节选）　国家机关和参照公务员法进行管理的事业单位、社会团体的工作人员，因见义勇为负伤、致残、牺牲的，其医疗费由所在单位支付。
事项与原文指定办理方
-/
def check_bc1593e02c5e_15 : Rule :=
  ⟨"国家机关和参照公务员法进行管理的事业单位、社会团体的工作人员，因见义勇为负伤、致残、牺牲的，其医疗费", "由所在单位支付", .assignment⟩
theorem rule_bc1593e02c5e_15 (e : Evidence) :
    applyRule check_bc1593e02c5e_15 e = result check_bc1593e02c5e_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc1593e02c5e_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc1593e02c5e_15.response = .yes :=
  triggered_iff check_bc1593e02c5e_15 e
example : tests check_bc1593e02c5e_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
