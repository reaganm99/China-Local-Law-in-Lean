import Std

/- 《自贡历史文化名城保护条例》
自贡市人民代表大会常务委员会 · 索引公布日 2023-06-01，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
-/

namespace LocalLaw.«四川省».«自贡市».«自贡历史文化名城保护条例»

/- 原文
第二条　自贡历史文化名城（以下称历史文化名城）的规划、保护、利用和监督管理，适用本条例。
历史文化名城的保护对象以井盐历史文化为核心，包括历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、文物、古生物化石遗迹、历史建筑、工业遗产、农村生产生活遗产、红色资源、非物质文化遗产、地名文化遗产、商业老字号、古树名木等。
法律法规对保护对象另有规定的，适用其规定。
-/

/- 条例适用与特别规定。规划、保护、利用及监督管理适用本条例；保护对象另有规定的适用其规定 -/
inductive Article2Activity where
  | planning | protection | use | supervision | unrelated
  deriving DecidableEq

inductive Article2Rule where
  | thisOrdinance | particularProvision | outsideScope
  deriving DecidableEq

def article2Rule (heritageCity particularProvision : Bool) (activity : Article2Activity) :
    Article2Rule :=
  if !heritageCity || decide (activity = .unrelated) then .outsideScope
  else if particularProvision then .particularProvision
  else .thisOrdinance

theorem particularRulesTakePriority :
    article2Rule true true .protection = .particularProvision := by decide

example : article2Rule true false .planning = .thisOrdinance := by decide
example : article2Rule true false .unrelated = .outsideScope := by decide

/- 原文
第十条　历史文化名城保护实行保护名录制度。
下列保护对象应当纳入保护名录：
（一）以自流井老街、西秦会馆—中华路片区和大安老街为核心的自流井—大安历史城区，以贡井老街河街为核心的贡井历史城区；
（二）以贡井艾叶横街、富顺文庙—西湖等为代表的历史文化街区；
（三）以仙市镇、赵化镇等为代表的历史文化名镇；
（四）以三多寨村、吕仙村等为代表的传统村落；
（五）以安全巷民国时期政府大院旧址、善后桥等为代表的历史建筑；
（六）以燊海井、荣县大佛石窟、张伯卿公馆等为代表的文物保护单位，以及尚未核定为文物保护单位的不可移动文物；
（七）以大山铺恐龙化石群遗址、凉高山长山岭硅化木遗迹等为代表的古生物化石遗迹；
（八）以东源井古盐场、大安盐厂旧址等为代表的工业遗产；
（九）以龚扇制作技艺、富顺豆花制作工艺等为代表的农村生产生活遗产；
（十）以江姐故居、吴玉章故居等为代表的红色资源；
（十一）以自贡井盐深钻汲制技艺、自贡灯会、自贡扎染技艺等为代表的非物质文化遗产；
（十二）以路边井、大安寨、三八路等为代表的地名文化遗产；
（十三）以“天车牌”香辣酱、太源井晒醋等为代表的商业老字号；
（十四）以荣县双石镇蔡家堰村吴玉章手植黄桷兰、大安区新民镇富华村明代罗汉松等为代表的古树名木；
（十五）法律法规规定的其他保护对象。
-/

/- 保护名录。列举十四项保护类别及法律法规规定的其他保护对象 -/
inductive Article10Category where
  | historicUrbanArea | historicBlock | historicTown | traditionalVillage | historicBuilding
  | protectedRelicUnit | unclassifiedImmovableRelic | fossilSite | industrialHeritage
  | ruralHeritage | revolutionaryHeritage | intangibleHeritage | placeNameHeritage
  | timeHonoredBusiness | notableTree | otherwiseRequiredByLaw | other

def article10MustList : Article10Category → Bool
  | .other => false
  | _ => true

theorem unclassifiedImmovableRelicMustBeListed :
    article10MustList .unclassifiedImmovableRelic = true := by decide

example : article10MustList .otherwiseRequiredByLaw = true := by decide
example : article10MustList .other = false := by decide

/- 原文
第十四条　市住房城乡建设行政主管部门应当会同有关部门建立统一信息平台，对列入保护名录的保护对象建立保护档案数据库并向社会公开，但依法应当保密的除外。
-/

/- 保护档案公开。列入保护名录的对象建立档案；依法保密仅限制公开 -/
def article14Duties (listed confidentialByLaw : Bool) : Bool × Bool :=
  (listed, listed && !confidentialByLaw)

theorem confidentialListedObjectsStillNeedRecords :
    article14Duties true true = (true, false) := by decide

example : article14Duties true false = (true, true) := by decide
example : article14Duties false false = (false, false) := by decide

end LocalLaw.«四川省».«自贡市».«自贡历史文化名城保护条例»
