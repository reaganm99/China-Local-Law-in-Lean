import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第九条（节选）　新建的农村集中居住区，应当统一建设雨污分流管网和处理设施，并配备符合要求的垃圾分类收集设施。
并列行为核对
-/
def check_93087593f13e_9 : Rule := ⟨"新建的农村集中居住区，", "统一建设雨污分流管网和处理设施", .none, "配备符合要求的垃圾分类收集设施"⟩
theorem rule_93087593f13e_9 (e : Evidence) :
    review check_93087593f13e_9 e = .met ↔ fulfilled check_93087593f13e_9 e :=
  met_iff check_93087593f13e_9 e
example : tests check_93087593f13e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十一条（节选）　制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件和其他政策措施等，应当开展公平竞争审查，充分听取有关市场主体、行业协会商会、消费者等方面的意见，并建立健全意见采纳情况反馈机制。
并列行为核对
-/
def check_ee3cb8939a94_41 : Rule := ⟨"制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件和其他政策措施等，", "开展公平竞争审查，充分听取有关市场主体、行业协会商会、消费者等方面的意见", .none, "建立健全意见采纳情况反馈机制"⟩
theorem rule_ee3cb8939a94_41 (e : Evidence) :
    review check_ee3cb8939a94_41 e = .met ↔ fulfilled check_ee3cb8939a94_41 e :=
  met_iff check_ee3cb8939a94_41 e
example : tests check_ee3cb8939a94_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第十四条（节选）　景区开放应当符合法律、法规规定的条件，并听取旅游主管部门的意见。
并列行为核对
-/
def check_1f5b34e1be37_14 : Rule := ⟨"景区开放", "符合法律、法规规定的条件", .none, "听取旅游主管部门的意见"⟩
theorem rule_1f5b34e1be37_14 (e : Evidence) :
    review check_1f5b34e1be37_14 e = .met ↔ fulfilled check_1f5b34e1be37_14 e :=
  met_iff check_1f5b34e1be37_14 e
example : tests check_1f5b34e1be37_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第十九条（节选）　各级河长应当对责任河湖的水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复等管理保护工作，开展巡查调研，重点对侵占河湖水域岸线、超标排污、非法采砂洗砂、非法养殖、非法捕捞、电毒炸鱼、非法倾倒垃圾等突出问题进行巡查，并做好记录。
并列行为核对
-/
def check_57a5cf561ff8_19 : Rule := ⟨"各级河长", "对责任河湖的水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复等管理保护工作，开展巡查调研，重点对侵占河湖水域岸线、超标排污、非法采砂洗砂、非法养殖、非法捕捞、电毒炸鱼、非法倾倒垃圾等突出问题进行巡查", .none, "做好记录"⟩
theorem rule_57a5cf561ff8_19 (e : Evidence) :
    review check_57a5cf561ff8_19 e = .met ↔ fulfilled check_57a5cf561ff8_19 e :=
  met_iff check_57a5cf561ff8_19 e
example : tests check_57a5cf561ff8_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第二十三条（节选）　电梯维护保养单位在本市从事电梯维护保养业务，应当在本市设置固定经营场所，配备相应的作业人员，并在本市首次开展业务前将维护保养合同等应急救援基础信息书面告知市特种设备安全监督管理部门。
并列行为核对
-/
def check_27f5de6fba15_23 : Rule := ⟨"电梯维护保养单位在本市从事电梯维护保养业务，", "在本市设置固定经营场所，配备相应的作业人员", .none, "在本市首次开展业务前将维护保养合同等应急救援基础信息书面告知市特种设备安全监督管理部门"⟩
theorem rule_27f5de6fba15_23 (e : Evidence) :
    review check_27f5de6fba15_23 e = .met ↔ fulfilled check_27f5de6fba15_23 e :=
  met_iff check_27f5de6fba15_23 e
example : tests check_27f5de6fba15_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十四条（节选）　参加政府投资项目、政府采购和招标投标、表彰奖励评选等涉及知识产权活动，应当向负责该事项的主管部门提交不侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
并列行为核对
-/
def check_6a915530506b_44 : Rule := ⟨"参加政府投资项目、政府采购和招标投标、表彰奖励评选等涉及知识产权活动，", "向负责该事项的主管部门提交不侵犯他人知识产权的书面承诺", .none, "在签订协议时约定违背承诺的责任"⟩
theorem rule_6a915530506b_44 (e : Evidence) :
    review check_6a915530506b_44 e = .met ↔ fulfilled check_6a915530506b_44 e :=
  met_iff check_6a915530506b_44 e
example : tests check_6a915530506b_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
