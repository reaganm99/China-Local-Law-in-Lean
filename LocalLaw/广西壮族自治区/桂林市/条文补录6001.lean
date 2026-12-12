import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文节选
第九条（节选）　在会仙湿地公园内摆摊经营或者举办大型活动，应当在湿地公园管理机构指定区域内进行，并及时清理现场、恢复环境。
同案两步履行核对
-/
def check_1cfadcd1bf7d_9 : Rule :=
  ⟨"在会仙湿地公园内摆摊经营或者举办大型活动，应当", "在湿地公园管理机构指定区域内进行", "并", "及时清理现场、恢复环境", .must⟩
theorem rule_1cfadcd1bf7d_9 (e : Evidence) :
    review check_1cfadcd1bf7d_9 e = .met ↔ complete check_1cfadcd1bf7d_9 e :=
  met_iff check_1cfadcd1bf7d_9 e
example : tests check_1cfadcd1bf7d_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十八条（节选）　提案人提出地方性法规案，应当在市人民代表大会会议或者常务委员会会议举行的三十日前提出，并提交有关材料送常务委员会法制工作委员会审查。
同案两步履行核对
-/
def check_fdd75db03942_18 : Rule :=
  ⟨"提案人提出地方性法规案，应当", "在市人民代表大会会议或者常务委员会会议举行的三十日前提出", "并", "提交有关材料送常务委员会法制工作委员会审查", .must⟩
theorem rule_fdd75db03942_18 (e : Evidence) :
    review check_fdd75db03942_18 e = .met ↔ complete check_fdd75db03942_18 e :=
  met_iff check_fdd75db03942_18 e
example : tests check_fdd75db03942_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第九条（节选）　漓江风景名胜区内的水体、峰林峰丛地貌、岩溶洞穴、湿地、江河沿岸洲岛、林木植被、野生动物等自然资源，文物古迹、传统村落、古建筑、古树名木、历史遗址、园林建筑、摩崖石刻等人文景观，应当严格保护，不得破坏或者随意改变。
同案履行及禁止核对
-/
def check_fdd725fcc9f1_9 : Rule :=
  ⟨"漓江风景名胜区内的水体、峰林峰丛地貌、岩溶洞穴、湿地、江河沿岸洲岛、林木植被、野生动物等自然资源，文物古迹、传统村落、古建筑、古树名木、历史遗址、园林建筑、摩崖石刻等人文景观，应当", "严格保护", "不得", "破坏或者随意改变", .mustNot⟩
theorem rule_fdd725fcc9f1_9 (e : Evidence) :
    review check_fdd725fcc9f1_9 e = .met ↔ complete check_fdd725fcc9f1_9 e :=
  met_iff check_fdd725fcc9f1_9 e
example : tests check_fdd725fcc9f1_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
