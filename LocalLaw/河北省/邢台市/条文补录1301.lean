import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十七条（节选）　禁止携带电动自行车及其电池进入电梯轿厢；
直接禁止行为
-/
def check_7ea45063f623_17 : Rule := ⟨.direct, "", "", "携带电动自行车及其电池进入电梯轿厢"⟩
theorem rule_7ea45063f623_17 (e : Evidence) :
    review check_7ea45063f623_17 e = .conflict ↔ conflictFacts check_7ea45063f623_17 e :=
  conflict_iff check_7ea45063f623_17 e
example : tests check_7ea45063f623_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第十六条（节选）　禁止个人饲养烈性犬。
直接禁止行为
-/
def check_b4d157941a6c_16 : Rule := ⟨.direct, "", "", "个人饲养烈性犬"⟩
theorem rule_b4d157941a6c_16 (e : Evidence) :
    review check_b4d157941a6c_16 e = .conflict ↔ conflictFacts check_b4d157941a6c_16 e :=
  conflict_iff check_b4d157941a6c_16 e
example : tests check_b4d157941a6c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第三十四条（节选）　不得占用城市道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动。
直接禁止行为
-/
def check_b4d157941a6c_34 : Rule := ⟨.direct, "", "", "占用城市道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动"⟩
theorem rule_b4d157941a6c_34 (e : Evidence) :
    review check_b4d157941a6c_34 e = .conflict ↔ conflictFacts check_b4d157941a6c_34 e :=
  conflict_iff check_b4d157941a6c_34 e
example : tests check_b4d157941a6c_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十一条（节选）　禁止将工业生产用水、再生水、污水、排水、自备水等管道系统与城镇供水管网直接连接。
直接禁止行为
-/
def check_70730fdfe497_11 : Rule := ⟨.direct, "", "", "将工业生产用水、再生水、污水、排水、自备水等管道系统与城镇供水管网直接连接"⟩
theorem rule_70730fdfe497_11 (e : Evidence) :
    review check_70730fdfe497_11 e = .conflict ↔ conflictFacts check_70730fdfe497_11 e :=
  conflict_iff check_70730fdfe497_11 e
example : tests check_70730fdfe497_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第二十二条（节选）　禁止擅自将自建供水设施的供水管网系统与城镇公共供水管网系统连接。
擅自行为限制
-/
def check_70730fdfe497_22 : Rule := ⟨.unilateral, "", "擅自", "将自建供水设施的供水管网系统与城镇公共供水管网系统连接"⟩
theorem rule_70730fdfe497_22 (e : Evidence) :
    review check_70730fdfe497_22 e = .conflict ↔ conflictFacts check_70730fdfe497_22 e :=
  conflict_iff check_70730fdfe497_22 e
example : tests check_70730fdfe497_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十六条（节选）　家庭教育指导机构开展家庭教育指导服务活动，不得组织或者变相组织营利性教育培训。
直接禁止行为
-/
def check_bae0cf870a55_26 : Rule := ⟨.direct, "家庭教育指导机构开展家庭教育指导服务活动，", "", "组织或者变相组织营利性教育培训"⟩
theorem rule_bae0cf870a55_26 (e : Evidence) :
    review check_bae0cf870a55_26 e = .conflict ↔ conflictFacts check_bae0cf870a55_26 e :=
  conflict_iff check_bae0cf870a55_26 e
example : tests check_bae0cf870a55_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第十九条（节选）　禁止直接排放有毒有害大气污染物。
直接禁止行为
-/
def check_f05aa59b9a07_19 : Rule := ⟨.direct, "", "", "直接排放有毒有害大气污染物"⟩
theorem rule_f05aa59b9a07_19 (e : Evidence) :
    review check_f05aa59b9a07_19 e = .conflict ↔ conflictFacts check_f05aa59b9a07_19 e :=
  conflict_iff check_f05aa59b9a07_19 e
example : tests check_f05aa59b9a07_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第九条（节选）　没有法律、法规、规章依据，不得增设政务服务事项的办理条件和环节。
直接禁止行为
-/
def check_f181d0377f91_9 : Rule := ⟨.direct, "没有法律、法规、规章依据，", "", "增设政务服务事项的办理条件和环节"⟩
theorem rule_f181d0377f91_9 (e : Evidence) :
    review check_f181d0377f91_9 e = .conflict ↔ conflictFacts check_f181d0377f91_9 e :=
  conflict_iff check_f181d0377f91_9 e
example : tests check_f181d0377f91_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十一条（节选）　不得将政务数据用于与履行职责无关的活动或者随意更改、编造政务数据。
直接禁止行为
-/
def check_f181d0377f91_21 : Rule := ⟨.direct, "", "", "将政务数据用于与履行职责无关的活动或者随意更改、编造政务数据"⟩
theorem rule_f181d0377f91_21 (e : Evidence) :
    review check_f181d0377f91_21 e = .conflict ↔ conflictFacts check_f181d0377f91_21 e :=
  conflict_iff check_f181d0377f91_21 e
example : tests check_f181d0377f91_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十二条（节选）　严禁以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_f181d0377f91_22 : Rule := ⟨.direct, "", "", "以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_f181d0377f91_22 (e : Evidence) :
    review check_f181d0377f91_22 e = .conflict ↔ conflictFacts check_f181d0377f91_22 e :=
  conflict_iff check_f181d0377f91_22 e
example : tests check_f181d0377f91_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十三条（节选）　禁止新闻媒体捏造虚假信息或者歪曲事实进行不实报道。
直接禁止行为
-/
def check_f181d0377f91_53 : Rule := ⟨.direct, "", "", "新闻媒体捏造虚假信息或者歪曲事实进行不实报道"⟩
theorem rule_f181d0377f91_53 (e : Evidence) :
    review check_f181d0377f91_53 e = .conflict ↔ conflictFacts check_f181d0377f91_53 e :=
  conflict_iff check_f181d0377f91_53 e
example : tests check_f181d0377f91_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十八条（节选）　采砂经营主体的合法采砂权利依法受到保护，任何人不得非法侵害。
直接禁止行为
-/
def check_f451e0e16617_18 : Rule := ⟨.direct, "采砂经营主体的合法采砂权利依法受到保护，任何人", "", "非法侵害"⟩
theorem rule_f451e0e16617_18 (e : Evidence) :
    review check_f451e0e16617_18 e = .conflict ↔ conflictFacts check_f451e0e16617_18 e :=
  conflict_iff check_f451e0e16617_18 e
example : tests check_f451e0e16617_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
