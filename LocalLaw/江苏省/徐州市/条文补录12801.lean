import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第十条（节选）　本市历史文化名城保护对象包括：（一）户部山、状元府等历史文化街区；（二）窑湾镇等历史文化名镇，历史文化名村，传统村落；（三）“彭城七里”徐州城市历史文脉；（四）京杭大运河徐州段；（五）城下城遗址等地下文物埋藏区；（六）汉楚王墓群、花厅遗址、云龙山摩崖造像等不可移动文物，徐州博物馆等历史建筑；（七）徐州剪纸、徐州香包、徐州琴书等非物质文化遗产；（八）淮海战役纪念建筑群等红色物质资源和红色非物质资源；（九）邳州银杏栽培等农业文化遗产、古黄河明大堤等水利遗产、彭城路等地名文化遗产以及近现代工业遗产遗存；（十）历史延续的河湖水系、道路体系、古树名木等历史环境要素以及与历史文化名城价值紧密相关的历史城区山水形胜、空间格局等自然与人文景观；（十一）其他具有历史价值的保护对象。
列举事项的分项归属
-/
def check_ce53811ab09c_10 : Rule :=
  ⟨"本市历史文化名城保护对象包括：", .candidate, ["户部山、状元府等历史文化街区", "窑湾镇等历史文化名镇，历史文化名村，传统村落", "“彭城七里”徐州城市历史文脉", "京杭大运河徐州段", "城下城遗址等地下文物埋藏区", "汉楚王墓群、花厅遗址、云龙山摩崖造像等不可移动文物，徐州博物馆等历史建筑", "徐州剪纸、徐州香包、徐州琴书等非物质文化遗产", "淮海战役纪念建筑群等红色物质资源和红色非物质资源", "邳州银杏栽培等农业文化遗产、古黄河明大堤等水利遗产、彭城路等地名文化遗产以及近现代工业遗产遗存", "历史延续的河湖水系、道路体系、古树名木等历史环境要素以及与历史文化名城价值紧密相关的历史城区山水形胜、空间格局等自然与人文景观", "其他具有历史价值的保护对象"]⟩
theorem rule_ce53811ab09c_10 (e : Evidence) :
    confirmed check_ce53811ab09c_10 e = true ↔ e.sameCase = true ∧ e.common check_ce53811ab09c_10.head = .yes ∧
      (∃ s ∈ check_ce53811ab09c_10.items, matched check_ce53811ab09c_10 e s = true) ∧
      (requiresAll check_ce53811ab09c_10.mode = true → ∀ s ∈ check_ce53811ab09c_10.items, accounted check_ce53811ab09c_10 e s = true) :=
  confirmed_iff check_ce53811ab09c_10 e
set_option maxRecDepth 4096 in
example : tests check_ce53811ab09c_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第十一条（节选）　下列区域不得新建取水井：（一）徐州市市区三环路内自来水供水管网到达的区域；（二）地下水超采、地面出现沉降的区域；（三）影响建筑物安全的区域；（四）地下水不符合国家规定的生产、生活用水标准的区域；（五）法律、法规规定的其他不宜取水的区域。
列举禁令的行为命中
-/
def check_72edbd6f5322_11 : Rule :=
  ⟨"下列区域不得新建取水井：", .prohibited, ["徐州市市区三环路内自来水供水管网到达的区域", "地下水超采、地面出现沉降的区域", "影响建筑物安全的区域", "地下水不符合国家规定的生产、生活用水标准的区域", "法律、法规规定的其他不宜取水的区域"]⟩
theorem rule_72edbd6f5322_11 (e : Evidence) :
    confirmed check_72edbd6f5322_11 e = true ↔ e.sameCase = true ∧ e.common check_72edbd6f5322_11.head = .yes ∧
      (∃ s ∈ check_72edbd6f5322_11.items, matched check_72edbd6f5322_11 e s = true) ∧
      (requiresAll check_72edbd6f5322_11.mode = true → ∀ s ∈ check_72edbd6f5322_11.items, accounted check_72edbd6f5322_11 e s = true) :=
  confirmed_iff check_72edbd6f5322_11 e
set_option maxRecDepth 4096 in
example : tests check_72edbd6f5322_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
