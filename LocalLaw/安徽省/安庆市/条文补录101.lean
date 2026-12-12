import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文
第三十三条　制定与市场主体生产经营活动密切相关的规范性文件，除依法需要保密的外，应当坚持全过程公开、透明的原则，广泛征求市场主体、行业协会商会等方面的意见，并建立健全意见采纳反馈机制，保障公众的知情权、参与权。向社会公开征求意见的期限一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_7cdc6358b6c6_33 := floorMet 30
theorem rule_7cdc6358b6c6_33 (actual : Nat) : check_7cdc6358b6c6_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7cdc6358b6c6_33 29, check_7cdc6358b6c6_33 30, check_7cdc6358b6c6_33 31) = (false, true, true) := by decide

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文
第十七条　物业管理区域内有下列情形之一的，乡镇人民政府、街道办事处可以组织成立物业管理委员会，临时代替业主委员会开展住宅小区物业管理工作。
（一）老旧小区不具备成立业主大会条件；
（二）具备成立业主大会条件，但确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
物业管理委员会由乡镇人民政府、街道办事处、村（居）民委员会、公安派出所、建设单位、业主代表等七人以上单数组成，其中业主代表不少于二分之一。
物业管理委员会暂时代行业主委员会职责，组织业主决定物业管理事项，推动业主大会、业主委员会成立。业主大会选举产生业主委员会后，物业管理委员会自行解散。
物业管理委员会的任期一般不超过三年。
数量上限 · 「不超过三年」
-/
def check_469875f9e9c1_17 := ceilingMet 3
theorem rule_469875f9e9c1_17 (actual : Nat) : check_469875f9e9c1_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_469875f9e9c1_17 2, check_469875f9e9c1_17 3, check_469875f9e9c1_17 4) = (true, true, false) := by decide

end LocalLaw.Supplement
