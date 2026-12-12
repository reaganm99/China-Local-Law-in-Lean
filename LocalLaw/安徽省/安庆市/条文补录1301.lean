import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十一条（节选）　建立停止服务的预警机制，不得违法拒绝或者中断服务。
直接禁止行为
-/
def check_7cdc6358b6c6_21 : Rule := ⟨.direct, "建立停止服务的预警机制，", "", "违法拒绝或者中断服务"⟩
theorem rule_7cdc6358b6c6_21 (e : Evidence) :
    review check_7cdc6358b6c6_21 e = .conflict ↔ conflictFacts check_7cdc6358b6c6_21 e :=
  conflict_iff check_7cdc6358b6c6_21 e
example : tests check_7cdc6358b6c6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第二十条（节选）　化工中试基地内不得建设工业化生产项目和工业化生产装置。
直接禁止行为
-/
def check_e048c72abd64_20 : Rule := ⟨.direct, "化工中试基地内", "", "建设工业化生产项目和工业化生产装置"⟩
theorem rule_e048c72abd64_20 (e : Evidence) :
    review check_e048c72abd64_20 e = .conflict ↔ conflictFacts check_e048c72abd64_20 e :=
  conflict_iff check_e048c72abd64_20 e
example : tests check_e048c72abd64_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第三十二条（节选）　不得擅自在核心景区、半边街、码头周边、景区道路两侧等处堆放货物、摆摊设点、出店经营和流动经营；
擅自行为限制
-/
def check_d08131d3167d_32 : Rule := ⟨.unilateral, "", "擅自", "在核心景区、半边街、码头周边、景区道路两侧等处堆放货物、摆摊设点、出店经营和流动经营"⟩
theorem rule_d08131d3167d_32 (e : Evidence) :
    review check_d08131d3167d_32 e = .conflict ↔ conflictFacts check_d08131d3167d_32 e :=
  conflict_iff check_d08131d3167d_32 e
example : tests check_d08131d3167d_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第十四条（节选）　禁止使用电鱼、毒鱼、炸鱼等方法破坏长江江豚资源及其生存环境的行为。
直接禁止行为
-/
def check_e3b24f71ce2e_14 : Rule := ⟨.direct, "", "", "使用电鱼、毒鱼、炸鱼等方法破坏长江江豚资源及其生存环境的行为"⟩
theorem rule_e3b24f71ce2e_14 (e : Evidence) :
    review check_e3b24f71ce2e_14 e = .conflict ↔ conflictFacts check_e3b24f71ce2e_14 e :=
  conflict_iff check_e3b24f71ce2e_14 e
example : tests check_e3b24f71ce2e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
