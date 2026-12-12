import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文
第四十六条　拟提请常务委员会会议表决的法规案，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请甘肃省人大常委会审查批准；经批准后，由自治州人民代表大会常务委员会发布公告予以公布。并在公布后的十五日内，将公告、法规文本、法规说明和批准决定等有关备案材料送甘肃省人大常委会。
日数余量 · 「自通过之日起三十日内」
-/
def check_33bf3bc0a0e0_46 := remaining .day 30
theorem rule_33bf3bc0a0e0_46 (used : Nat) :
    (∃ r : Int, check_33bf3bc0a0e0_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_33bf3bc0a0e0_46 .day 29, check_33bf3bc0a0e0_46 .day 30, check_33bf3bc0a0e0_46 .day 31, check_33bf3bc0a0e0_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第九条　一个物业管理区域内，已交付的专有部分面积达到建筑物总面积百分之五十以上，或者达到百分之三十以上不足百分之五十，但首个房屋单元出售并实际交付使用已满两年的，建设单位应当向物业所在地的县（市）物业主管部门、街道办事处或者乡（镇）人民政府报送下列筹备首次业主大会会议的文件资料：
（一）物业管理区域证明；
（二）房屋及建筑物面积清册；
（三）业主名册；
（四）建筑规划总平面图；
（五）交付使用共用设施设备的证明；
（六）物业服务用房配置证明；
（七）其他有关的文件资料。
符合成立业主大会条件的，县（市）物业主管部门和街道办事处、乡（镇）人民政府，应当在收到提出筹备业主大会书面申请后六十日内，负责组织、指导成立首次业主大会会议筹备组。
日数余量 · 「六十日内」
-/
def check_964f80f2700f_9 := remaining .day 60
theorem rule_964f80f2700f_9 (used : Nat) :
    (∃ r : Int, check_964f80f2700f_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_964f80f2700f_9 .day 59, check_964f80f2700f_9 .day 60, check_964f80f2700f_9 .day 61, check_964f80f2700f_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第十二条　业主委员会委员应当符合下列条件：
（一）系本物业管理区域内的业主，遵守法律法规，热心公益事业，责任心强，具有一定组织能力；
（二）有履行业主委员会委员职务的能力和时间保证；
（三）法律法规规定的其他条件。
全部条件 · 「业主委员会委员应当符合下列条件：」
-/
def check_964f80f2700f_12 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_964f80f2700f_12 (x1 x2 x3 : Bool) :
    check_964f80f2700f_12 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_964f80f2700f_12, and_assoc]
example : (check_964f80f2700f_12 true true true, check_964f80f2700f_12 true true false, check_964f80f2700f_12 false true true) =
    (true, false, false) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第十三条　业主大会定期会议按照业主大会议事规则的规定召开。
业主委员会未按业主大会议事规则按期召集业主大会会议的，街道办事处、乡（镇）人民政府应当督促召开业主大会会议。
有下列情形之一的，业主委员会应当召集业主大会临时会议：
（一）发生重大事故或者紧急事件，需要及时处理的；
（二）经百分之二十以上业主提议的；
（三）业主委员会委员缺额人数超过总人数二分之一，或者业主委员会主任缺额，或者二名副主任缺额的；
（四）业主大会议事规则或者管理规约规定的其他需要召开业主大会临时会议的。
任一情形 · 「有下列情形之一的，业主委员会应当召集业主大会临时会议：」
-/
def check_964f80f2700f_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_964f80f2700f_13 (x1 x2 x3 x4 : Bool) :
    check_964f80f2700f_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_964f80f2700f_13, and_assoc]
example : (check_964f80f2700f_13 false false false false, check_964f80f2700f_13 false false false true, check_964f80f2700f_13 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第十五条　业主委员会应当自选举产生之日起三十日内，持下列材料向物业所在地的县（市）物业主管部门和街道办事处或者乡（镇）人民政府备案：
（一）业主大会成立和业主委员会选举的情况；
（二）管理规约；
（三）业主大会议事规则；
（四）业主大会决定的其他事项。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_964f80f2700f_15 := remaining .day 30
theorem rule_964f80f2700f_15 (used : Nat) :
    (∃ r : Int, check_964f80f2700f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_964f80f2700f_15 .day 29, check_964f80f2700f_15 .day 30, check_964f80f2700f_15 .day 31, check_964f80f2700f_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第十八条　业主大会会议选举出新一届业主委员会之日起十日内，上一届业主委员会应当将其保管的有关凭证、档案等文件资料、印章及其他属于业主共有的财物等，移交新一届业主委员会。拒不移交的，新一届业主委员会可以请求县（市）物业主管部门、街道办事处或者乡（镇）人民政府责令限期移交、退出。
日数余量 · 「十日内」
-/
def check_964f80f2700f_18 := remaining .day 10
theorem rule_964f80f2700f_18 (used : Nat) :
    (∃ r : Int, check_964f80f2700f_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_964f80f2700f_18 .day 9, check_964f80f2700f_18 .day 10, check_964f80f2700f_18 .day 11, check_964f80f2700f_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第二十条　业主委员会委员不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）非法索取、收受建设单位、物业服务人或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便要求物业服务企业内任职或者减免其个人物业服务费；
（四）擅自以业主大会或者业主委员会的名义从事活动；
（五）其他有损业主共同利益或者可能影响其公正履行职责的行为。
禁止行为 · 「业主委员会委员不得有下列行为：」
-/
def check_964f80f2700f_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_964f80f2700f_20 (x1 x2 x3 x4 x5 : Bool) :
    check_964f80f2700f_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_964f80f2700f_20, and_assoc]
example : (check_964f80f2700f_20 false false false false false, check_964f80f2700f_20 false false false false true, check_964f80f2700f_20 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第二十一条　业主委员会委员有下列情形之一的，经业主委员会三分之一以上委员或者百分之二十以上的业主提议，可以决定终止其委员资格：
（一）以书面方式提出辞职请求的；
（二）不履行委员职责的；
（三）利用委员资格谋取私利的；
（四）侵害其他业主、物业使用人或者物业服务人合法权益的；
（五）因其他原因不宜担任业主委员会委员的。
任一情形 · 「业主委员会委员有下列情形之一的，经业主委员会三分之一以上委员或者百分之二十以上的业主提议，可以决定终止其委员资格：」
-/
def check_964f80f2700f_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_964f80f2700f_21 (x1 x2 x3 x4 x5 : Bool) :
    check_964f80f2700f_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_964f80f2700f_21, and_assoc]
example : (check_964f80f2700f_21 false false false false false, check_964f80f2700f_21 false false false false true, check_964f80f2700f_21 true false false false false) =
    (false, true, true) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第二十二条　有下列情形之一的，物业所在地的街道办事处、乡（镇）人民政府负责组建物业管理委员会：
（一）业主大会筹备组未能在九十天内召开业主大会；
（二）具备成立业主大会条件，但因其他原因未成立的；
（三）不具备成立业主大会条件的；
（四）已召开首次业主大会，但未能选举产生业主委员会的。
物业管理委员会作为临时机构，依照本条例承担业主委员会的相关职责，组织业主共同决定物业管理事项，推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
物业管理委员会由物业所在地的街道办事处、乡（镇）人民政府组织社区党组织、居（村）民委员会成员、业主代表等七人以上单数组成。其中业主代表应当不少于物业管理委员会成员人数的二分之一，由街道办事处、乡（镇）人民政府通过听取业主意见、召开座谈会等方式，在自愿参加的业主中确定。业主代表适用本条例第十二条关于业主委员会成员条件的规定。
物业管理委员会主任由社区党组织、居（村）民委员会代表担任；副主任由社区党组织、居（村）民委员会指定一名业主代表担任。物业管理委员会成员名单应当在物业管理区域内显著位置进行不少于七日的公告。
物业管理委员会会议由主任或者主任委托的副主任召集和主持。三分之一以上的成员提议召开物业管理委员会会议的，应当组织召开会议。
物业管理委员会任期一般不超过三年。任期届满仍未推动业主大会并选举产生业主委员会的，由物业所在地的街道办事处或者乡（镇）人民政府应当在三十日内解散物业管理委员会，并在物业管理区域内显著位置公告。
日数余量 · 「三十日内」
-/
def check_964f80f2700f_22 := remaining .day 30
theorem rule_964f80f2700f_22 (used : Nat) :
    (∃ r : Int, check_964f80f2700f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_964f80f2700f_22 .day 29, check_964f80f2700f_22 .day 30, check_964f80f2700f_22 .day 31, check_964f80f2700f_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第二十六条　住宅小区的建设单位应当按照国家规定通过招标投标方式选聘物业服务人进行前期物业服务，并签订前期物业服务合同，合同期限不超过三年。投标人少于三个或者房屋建筑面积少于三万平方米（包括同一建设项目内非住宅的房屋建筑面积），经物业所在地的县（市）物业主管部门批准，可以采用协议方式选聘具备相应条件的物业服务人。
在业主委员会与业主大会选聘的物业服务人签订的物业服务合同生效时，前期物业服务合同自行终止。
前期物业服务期间，有下列情形之一的，建设单位应当依法重新选聘物业服务人，并监督物业服务人之间依法交接：
（一）前期物业服务合同期满，业主大会尚未成立，物业服务人不愿再续签合同的；
（二）物业服务人擅自撤离的；
（三）物业服务企业被吊销或者注销营业执照的；
（四）法律法规规定的其他情形。
任一情形 · 「前期物业服务期间，有下列情形之一的，建设单位应当依法重新选聘物业服务人，并监督物业服务人之间依法交接：」
-/
def check_964f80f2700f_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_964f80f2700f_26 (x1 x2 x3 x4 : Bool) :
    check_964f80f2700f_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_964f80f2700f_26, and_assoc]
example : (check_964f80f2700f_26 false false false false, check_964f80f2700f_26 false false false true, check_964f80f2700f_26 true false false false) =
    (false, true, true) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第五十三条　违反本条例第二十四条规定，建设单位在物业管理区域内不按照规定配置必要的物业管理用房的，由县（市）人民政府住房和城乡建设主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_964f80f2700f_53 := inBand 10000000 50000000
theorem rule_964f80f2700f_53 (fen : Nat) :
    check_964f80f2700f_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_964f80f2700f_53 9999999, check_964f80f2700f_53 10000000, check_964f80f2700f_53 50000000, check_964f80f2700f_53 50000001) =
    (false, true, true, false) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第五十四条　建设单位、物业服务人违反本条例第二十八条、第三十六条规定，不移交有关资料的，由县（市）人民政府住房和城乡建设主管部门责令限期整改；逾期仍不移交的，予以通报批评，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_964f80f2700f_54 := inBand 1000000 10000000
theorem rule_964f80f2700f_54 (fen : Nat) :
    check_964f80f2700f_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_964f80f2700f_54 999999, check_964f80f2700f_54 1000000, check_964f80f2700f_54 10000000, check_964f80f2700f_54 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第五十六条　物业主管部门，街道办事处或者乡（镇）人民政府，以及其他有关行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定的期限、条件划分物业管理区域的；
（二）未按照规定组织指导成立业主大会筹备组、业主大会，或者干预、阻挠业主委员会选举的；
（三）接到举报投诉不及时处理的；
（四）其他不履行法定职责的行为。
任一情形 · 「物业主管部门，街道办事处或者乡（镇）人民政府，以及其他有关行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_964f80f2700f_56 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_964f80f2700f_56 (x1 x2 x3 x4 : Bool) :
    check_964f80f2700f_56 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_964f80f2700f_56, and_assoc]
example : (check_964f80f2700f_56 false false false false, check_964f80f2700f_56 false false false true, check_964f80f2700f_56 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
