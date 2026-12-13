import Std

/- 《遵义历史文化名城保护条例》
遵义市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义历史文化名城保护条例»

/- 原文
第十四条　红色文化遗产、土司文化遗产、地域特色文化遗产是历史文化名城保护工作的重点，具体包括：
（一）以遵义会议为代表的革命纪念地体系，包括战斗遗址、名人住居、重要会议会址、红军长征行军路线等红色文化遗产；
（二）以海龙屯世界文化遗产、杨粲墓、杨辉墓、养马城遗址等为代表的播州土司文化遗产；
（三）酒文化、茶文化、尹珍文化、沙滩文化、抗战文化、浙大西迁文化、三线建设文化、民族民俗文化等其他地域特色文化遗产。
-/

/- 重点保护类别。核对原文列举的三类重点保护遗产。 -/
inductive HeritageCategory where
  | red | bozhouTusi | regional | outsideListedCategories
def listedPriority : HeritageCategory → Bool
  | .outsideListedCategories => false
  | _ => true
theorem bozhou_is_protection_priority : listedPriority .bozhouTusi = true := rfl
example : listedPriority .regional = true := rfl
example : listedPriority .outsideListedCategories = false := rfl

/- 原文
第十六条　老城历史文化街区位于历史城区，其重点保护对象参照历史城区保护内容的相关规定。
高桥历史文化街区重点保护长征十二厂工业厂区的整体空间格局、肌理和风貌。
历史文化名镇重点保护习水县土城镇、赤水市大同镇、湄潭县永兴镇、正安县安场镇、道真仡佬族苗族自治县洛龙镇等国家和省级历史文化名镇；历史文化名村重点保护赤水市丙安乡丙安村、务川仡佬族苗族自治县大坪镇龙潭村、红花岗区新舟镇沙滩村、凤冈县绥阳镇玛瑙村等国家和省级历史文化名村。
-/

/- 高桥街区。核对长征十二厂工业厂区三个重点保护要素。 -/
def gaoqiaoCoverage (layout fabric appearance : Bool) : Bool :=
  layout && fabric && appearance
theorem appearance_required_for_full_coverage : gaoqiaoCoverage true true false = false := rfl
example : gaoqiaoCoverage true true true = true := rfl
example : gaoqiaoCoverage true false true = false := rfl

/- 原文
第三十四条　在遵循保护规划的前提下，鼓励和支持对历史文化遗址进行合理利用，推动文化旅游产业发展，但不得破坏当地自然景观、人文景观和历史文化资源。
-/

/- 历史文化遗址的合理利用。核对遵循规划以及不破坏三类景观和资源的条件。 -/
def useConditions (followsPlan naturalDamage culturalDamage resourceDamage : Bool) : Bool :=
  followsPlan && !(naturalDamage || culturalDamage || resourceDamage)
theorem resource_damage_bars_use : useConditions true false false true = false := rfl
example : useConditions true false false false = true := rfl
example : useConditions false false false false = false := rfl

/- 原文
第五十二条　本条例所称传统风貌建筑，是指除文物保护单位、历史建筑外，具有一定建成历史，对历史城区和历史文化街区、名镇、名村整体风貌特征形成具有价值和意义的建（构）筑物。
-/

/- 传统风貌建筑的定义。核对时间和风貌价值，并排除文物保护单位与历史建筑。 -/
def traditionalStructure (hasHistory contributesRelicValue protectedUnit historicBuilding : Bool) : Bool :=
  hasHistory && contributesRelicValue && !(protectedUnit || historicBuilding)
theorem historic_building_excluded : traditionalStructure true true false true = false := rfl
example : traditionalStructure true true false false = true := rfl
example : traditionalStructure true true true false = false := rfl

end LocalLaw.«贵州省».«遵义市».«遵义历史文化名城保护条例»
