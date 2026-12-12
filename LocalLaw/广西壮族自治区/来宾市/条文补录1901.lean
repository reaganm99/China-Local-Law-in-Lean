import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第二十七条（节选）　鼓励有条件的国家机关、企事业单位向社会开放专用停车场，实行错时共享停车，并可实行有偿使用。
政策表述与资格
-/
def check_e272a4ac54cd_27 : Rule := ⟨"", [.encourage], .qualification "有条件的", "国家机关、企事业单位向社会开放专用停车场，实行错时共享停车，并可实行有偿使用"⟩
theorem rule_e272a4ac54cd_27 (e : Evidence) (cs : List Claim) :
    review check_e272a4ac54cd_27 e cs = .matchesText ↔ applies check_e272a4ac54cd_27 e cs :=
  matches_iff check_e272a4ac54cd_27 e cs
example : tests check_e272a4ac54cd_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第三条（节选）　各级人民政府支持、鼓励人民群众充分利用公共文化体育设施，开展形式多样、文明、健康的文化体育活动，依法保障人民群众参加文化体育活动的权利。
政策表述与事项
-/
def check_95eacf9f6f5d_3 : Rule := ⟨"各级人民政府", [.support, .encourage], .none, "人民群众充分利用公共文化体育设施，开展形式多样、文明、健康的文化体育活动，依法保障人民群众参加文化体育活动的权利"⟩
theorem rule_95eacf9f6f5d_3 (e : Evidence) (cs : List Claim) :
    review check_95eacf9f6f5d_3 e cs = .matchesText ↔ applies check_95eacf9f6f5d_3 e cs :=
  matches_iff check_95eacf9f6f5d_3 e cs
example : tests check_95eacf9f6f5d_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第二十三条（节选）　鼓励在大型住宅区、公共建筑群、大型商业综合体、大型公共文化场所和建筑高度超过一百米的公共建筑，以及城市与森林接壤地带，建设高于国家标准的公共消防设施和建筑消防设施。
政策表述与事项
-/
def check_db3a414dc42e_23 : Rule := ⟨"", [.encourage], .none, "在大型住宅区、公共建筑群、大型商业综合体、大型公共文化场所和建筑高度超过一百米的公共建筑，以及城市与森林接壤地带，建设高于国家标准的公共消防设施和建筑消防设施"⟩
theorem rule_db3a414dc42e_23 (e : Evidence) (cs : List Claim) :
    review check_db3a414dc42e_23 e cs = .matchesText ↔ applies check_db3a414dc42e_23 e cs :=
  matches_iff check_db3a414dc42e_23 e cs
example : tests check_db3a414dc42e_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十六条（节选）　鼓励各行业使用再生水，推广雨水收集和利用装置。
政策表述与事项
-/
def check_657404751534_36 : Rule := ⟨"", [.encourage], .none, "各行业使用再生水，推广雨水收集和利用装置"⟩
theorem rule_657404751534_36 (e : Evidence) (cs : List Claim) :
    review check_657404751534_36 e cs = .matchesText ↔ applies check_657404751534_36 e cs :=
  matches_iff check_657404751534_36 e cs
example : tests check_657404751534_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第十三条（节选）　鼓励城市二次供水设施建设、改造充分利用物联网、大数据、云计算、移动互联网等现代信息技术，满足在线监测、数据实时上传、远程管理控制等信息化、智能化管理要求。
政策表述与事项
-/
def check_e378c312b932_13 : Rule := ⟨"", [.encourage], .none, "城市二次供水设施建设、改造充分利用物联网、大数据、云计算、移动互联网等现代信息技术，满足在线监测、数据实时上传、远程管理控制等信息化、智能化管理要求"⟩
theorem rule_e378c312b932_13 (e : Evidence) (cs : List Claim) :
    review check_e378c312b932_13 e cs = .matchesText ↔ applies check_e378c312b932_13 e cs :=
  matches_iff check_e378c312b932_13 e cs
example : tests check_e378c312b932_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第十六条（节选）　鼓励和支持将城市二次供水设施移交或者依法委托城市公共供水企业管理，实行与城市公共供水管网一体化、专业化运行维护。
政策表述与事项
-/
def check_e378c312b932_16 : Rule := ⟨"", [.encourage, .support], .none, "将城市二次供水设施移交或者依法委托城市公共供水企业管理，实行与城市公共供水管网一体化、专业化运行维护"⟩
theorem rule_e378c312b932_16 (e : Evidence) (cs : List Claim) :
    review check_e378c312b932_16 e cs = .matchesText ↔ applies check_e378c312b932_16 e cs :=
  matches_iff check_e378c312b932_16 e cs
example : tests check_e378c312b932_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十四条（节选）　鼓励高层住宅建筑实行消防安全楼长制度，每栋高层住宅建筑明确一名消防安全楼长。
政策表述与事项
-/
def check_414f7201db68_14 : Rule := ⟨"", [.encourage], .none, "高层住宅建筑实行消防安全楼长制度，每栋高层住宅建筑明确一名消防安全楼长"⟩
theorem rule_414f7201db68_14 (e : Evidence) (cs : List Claim) :
    review check_414f7201db68_14 e cs = .matchesText ↔ applies check_414f7201db68_14 e cs :=
  matches_iff check_414f7201db68_14 e cs
example : tests check_414f7201db68_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十条（节选）　鼓励消防安全责任人为高层住宅建筑配备自救呼吸器、逃生缓降器、逃生梯等逃生疏散器材，并放置在醒目、便于操作的位置。
政策表述与事项
-/
def check_414f7201db68_20 : Rule := ⟨"", [.encourage], .none, "消防安全责任人为高层住宅建筑配备自救呼吸器、逃生缓降器、逃生梯等逃生疏散器材，并放置在醒目、便于操作的位置"⟩
theorem rule_414f7201db68_20 (e : Evidence) (cs : List Claim) :
    review check_414f7201db68_20 e cs = .matchesText ↔ applies check_414f7201db68_20 e cs :=
  matches_iff check_414f7201db68_20 e cs
example : tests check_414f7201db68_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
