import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第二条（节选）　本规定适用于本市行政区域内下列公共场所的治安管理工作：（一）公共娱乐场所：营业性歌舞厅、卡拉OK厅、迪吧、夜总会、带歌舞表演的酒吧、电子游戏厅等；（二）公共服务场所：桑拿浴场（中心）、美容美发厅（廊）、按摩服务店（中心）、茶馆、棋牌室、游乐场、录像厅、酒吧（不含歌舞表演）、咖啡馆、度假村、网吧等；
按共同前提逐项核对前两项归属
-/
def check_bad9d2312979_2 : Rule :=
  ⟨"本规定适用于本市行政区域内下列公共场所的治安管理工作", .member, "公共娱乐场所：营业性歌舞厅、卡拉OK厅、迪吧、夜总会、带歌舞表演的酒吧、电子游戏厅等", "公共服务场所：桑拿浴场（中心）、美容美发厅（廊）、按摩服务店（中心）、茶馆、棋牌室、游乐场、录像厅、酒吧（不含歌舞表演）、咖啡馆、度假村、网吧等"⟩
theorem rule_bad9d2312979_2 (e : Evidence) (i : Position) :
    review check_bad9d2312979_2 e i = .listed ↔
    e.applies check_bad9d2312979_2 i (words check_bad9d2312979_2 i) = .yes ∧
    e.fact check_bad9d2312979_2 i (words check_bad9d2312979_2 i) = .yes :=
  positive_iff check_bad9d2312979_2 e i
example : tests check_bad9d2312979_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三条（节选）　本条例所称市政工程设施包括：（一）城市道路：机动车道、非机动车道、人行道及其附属设施；（二）城市桥涵：桥梁（含立交桥、跨河桥、高架桥、人行天桥）、涵洞及其附属设施；
按共同前提逐项核对前两项归属
-/
def check_9d62371b0773_3 : Rule :=
  ⟨"本条例所称市政工程设施包括", .member, "城市道路：机动车道、非机动车道、人行道及其附属设施", "城市桥涵：桥梁（含立交桥、跨河桥、高架桥、人行天桥）、涵洞及其附属设施"⟩
theorem rule_9d62371b0773_3 (e : Evidence) (i : Position) :
    review check_9d62371b0773_3 e i = .listed ↔
    e.applies check_9d62371b0773_3 i (words check_9d62371b0773_3 i) = .yes ∧
    e.fact check_9d62371b0773_3 i (words check_9d62371b0773_3 i) = .yes :=
  positive_iff check_9d62371b0773_3 e i
example : tests check_9d62371b0773_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十六条（节选）　从事下列零星施工和市政工程维修活动的，业主或者施工单位应当将施工区域有效隔离，防止建筑垃圾扩散污染周围环境：（一）供排水、电力、燃气、通信等管线、管道施工；（二）道路及交通设施维修；
按共同前提逐项核对前两项归属
-/
def check_56daf865b7ca_16 : Rule :=
  ⟨"从事下列零星施工和市政工程维修活动的，业主或者施工单位应当将施工区域有效隔离，防止建筑垃圾扩散污染周围环境", .member, "供排水、电力、燃气、通信等管线、管道施工", "道路及交通设施维修"⟩
theorem rule_56daf865b7ca_16 (e : Evidence) (i : Position) :
    review check_56daf865b7ca_16 e i = .listed ↔
    e.applies check_56daf865b7ca_16 i (words check_56daf865b7ca_16 i) = .yes ∧
    e.fact check_56daf865b7ca_16 i (words check_56daf865b7ca_16 i) = .yes :=
  positive_iff check_56daf865b7ca_16 e i
example : tests check_56daf865b7ca_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第九条（节选）　绿化控制带范围内禁止建设下列设施、项目：（一）剧毒物质、危险化学品的贮存、输送设施和垃圾填埋、焚烧项目；（二）高尔夫球场、人工滑雪场、度假区等严重污染水环境的旅游、娱乐等项目；
按共同前提逐项核对前两项归属
-/
def check_54ccddac04ca_9 : Rule :=
  ⟨"绿化控制带范围内禁止建设下列设施、项目", .member, "剧毒物质、危险化学品的贮存、输送设施和垃圾填埋、焚烧项目", "高尔夫球场、人工滑雪场、度假区等严重污染水环境的旅游、娱乐等项目"⟩
theorem rule_54ccddac04ca_9 (e : Evidence) (i : Position) :
    review check_54ccddac04ca_9 e i = .listed ↔
    e.applies check_54ccddac04ca_9 i (words check_54ccddac04ca_9 i) = .yes ∧
    e.fact check_54ccddac04ca_9 i (words check_54ccddac04ca_9 i) = .yes :=
  positive_iff check_54ccddac04ca_9 e i
example : tests check_54ccddac04ca_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
