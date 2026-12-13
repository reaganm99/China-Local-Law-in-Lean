import Std

/- 《白山市城市建筑外立面管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2018-04-08，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市建筑外立面管理条例»

/- 原文
第十四条　禁止在建筑外立面上擅自刻画、涂写、喷涂、胶贴等行为。
-/

/- 建筑外立面刻画、涂写、喷涂、胶贴。在建筑外立面实施列举行为且属擅自实施时，触发本条禁令。 -/
def facadeMarkingProhibited (onFacade listedAct authorized : Bool) : Bool :=
  onFacade && listedAct && !authorized

theorem unauthorizedFacadeMarkingProhibited (onFacade listedAct authorized : Bool)
    (hFacade : onFacade = true) (hAct : listedAct = true)
    (hAuth : authorized = false) :
    facadeMarkingProhibited onFacade listedAct authorized = true := by
  simp [facadeMarkingProhibited, hFacade, hAct, hAuth]

example : facadeMarkingProhibited true true false = true := by decide
example : facadeMarkingProhibited true true true = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市建筑外立面管理条例»


/- 《白山市城市建筑外立面管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2018-04-08，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市建筑外立面管理条例».Extra10

/- 原文
第十条　在建筑外立面上安装防盗防护设施、排气排烟设施、管线设施、空调外机、太阳能设备和空气能设备等附属设施和附加设备的，应当保持安全、完好、整洁、有序，与周围环境相协调，符合城市建筑外立面风貌标准。
-/

/- 第十条节选：建筑外立面上的一般附属设施和附加设备。在外立面上安装所列一般设备时，须满足安全、完好、整洁、有序、与周围环境协调及外立面风貌标准；不展开防盗防护设施 -/
def facadeCompliant (installedOnFacade safe intact clean orderly coordinated meetsStandard : Bool) : Bool :=
  !installedOnFacade || (safe && intact && clean && orderly && coordinated && meetsStandard)

theorem facadeStandardRequired (safe intact clean orderly coordinated : Bool) :
    facadeCompliant true safe intact clean orderly coordinated false = false := by
  simp [facadeCompliant]

example : facadeCompliant true true true true true true true = true := by decide
example : facadeCompliant true true false true true true true = false := by decide
example : facadeCompliant false false false false false false false = true := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市建筑外立面管理条例».Extra10
