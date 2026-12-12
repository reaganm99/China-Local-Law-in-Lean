import LocalLaw.Calendar

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文 · 末条
第三十八条　本规定自2026年11月1日起施行。2009年11月26日厦门市第十三届人民代表大会常务委员会第十九次会议通过，2010年3月26日福建省第十一届人民代表大会常务委员会第十四次会议批准；根据2016年2月26日厦门市第十四届人民代表大会常务委员会第三十三次会议《关于修改〈厦门市消防管理若干规定〉等三部法规的决定》第一次修正，2016年4月1日福建省第十二届人民代表大会常务委员会第二十二次会议批准；根据2018年6月29日厦门市第十五届人民代表大会常务委员会第十四次会议《关于修改〈厦门市海域使用管理规定〉等五部法规的决定》第二次修正，2018年9月30日福建省第十三届人民代表大会常务委员会第六次会议批准的《厦门市海洋环境保护若干规定》同时废止。
-/

namespace LocalLaw.«厦门市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«厦门市».Commencement
