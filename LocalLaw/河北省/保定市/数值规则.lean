import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文
第三十五条　配套建设的中小学校、幼儿园，开发建设单位与市、县级人民政府教育行政部门有委托配套建设合同的，按照配套建设合同履行移交手续。
没有委托配套建设合同的，居民住宅项目竣工验收备案手续完结后九十日内，开发建设单位应当将配套建设的中小学校和报建材料、设计施工图纸及有关证件原始件移交县级人民政府教育行政部门或者其指定的教育机构，并协助办理不动产首次登记。
接收单位应当对移交配套建设的中小学校公建设施及相关资料进行审核并到现场查验，符合要求的，与开发建设单位办理移交手续，不得放弃接收；未达到交付使用标准的，待整改达标后，再办理移交手续。
配套建设的幼儿园建成后无偿移交县级教育行政部门或者其指定的教育机构管理使用并签订相应合同。
期限余量 · 「九十日内」
-/
def left_ff8081817b149d62017b2f3b7ef83472 := remaining .day 90
theorem rule_ff8081817b149d62017b2f3b7ef83472 (used : Nat) :
    (∃ r : Int, left_ff8081817b149d62017b2f3b7ef83472 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817b149d62017b2f3b7ef83472 .day 89, left_ff8081817b149d62017b2f3b7ef83472 .day 90, left_ff8081817b149d62017b2f3b7ef83472 .day 91, left_ff8081817b149d62017b2f3b7ef83472 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文
第十四条　尚未纳入保护名录但具有保护价值的对象，经市、县级人民政府同意后，可以确定为预先保护对象，并自确定之日起七个工作日内由相关部门向所有权人、使用人发出预先保护通知，告知其应当采取的保护措施。
自预先保护通知送达之日起满一年，预先保护对象未纳入保护名录的，预先保护自行失效。
在预先保护期内，任何单位和个人不得损坏、擅自迁移、拆除预先保护对象。
期限余量 · 「自确定之日起七个工作日内」
-/
def left_ff8081818b287dfc018b45bb7ae80965 := remaining .workday 7
theorem rule_ff8081818b287dfc018b45bb7ae80965 (used : Nat) :
    (∃ r : Int, left_ff8081818b287dfc018b45bb7ae80965 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818b287dfc018b45bb7ae80965 .workday 6, left_ff8081818b287dfc018b45bb7ae80965 .workday 7, left_ff8081818b287dfc018b45bb7ae80965 .workday 8, left_ff8081818b287dfc018b45bb7ae80965 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第五十八条　违反本条例规定，城市公共汽车客运企业未按规定配置服务设施和运营标识的，由市、县级人民政府交通运输主管部门责令限期改正；逾期未改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808081752b7d430176990e08cc2ba0 := inBand 200000 500000
theorem rule_ff808081752b7d430176990e08cc2ba0 (fen : Nat) :
    fine_ff808081752b7d430176990e08cc2ba0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808081752b7d430176990e08cc2ba0 199999, fine_ff808081752b7d430176990e08cc2ba0 200000, fine_ff808081752b7d430176990e08cc2ba0 500000, fine_ff808081752b7d430176990e08cc2ba0 500001) =
    (false, true, true, false) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第五十八条　违反本条例规定，土地使用权人、管理人或者建设单位未按照要求进行临时绿化的，由园林绿化主管部门责令限期改正；逾期不改正的，按照临时绿化面积处每平方米一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff80818180641e14018068e14a486d92 := inBand 10000 20000
theorem rule_ff80818180641e14018068e14a486d92 (fen : Nat) :
    fine_ff80818180641e14018068e14a486d92 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80818180641e14018068e14a486d92 9999, fine_ff80818180641e14018068e14a486d92 10000, fine_ff80818180641e14018068e14a486d92 20000, fine_ff80818180641e14018068e14a486d92 20001) =
    (false, true, true, false) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第五十四条　违反本条例规定，占用道路、绿地、公共场所等室外场地从事车辆清洗、维修经营活动的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819aedd63e019b118504177df1 := inBand 50000 200000
theorem rule_ff8081819aedd63e019b118504177df1 (fen : Nat) :
    fine_ff8081819aedd63e019b118504177df1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819aedd63e019b118504177df1 49999, fine_ff8081819aedd63e019b118504177df1 50000, fine_ff8081819aedd63e019b118504177df1 200000, fine_ff8081819aedd63e019b118504177df1 200001) =
    (false, true, true, false) := by decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文
第四十六条　违反本条例规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由县级以上人民政府确定的监督管理部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a156d87af83ee3 := inBand 1000000 10000000
theorem rule_ff808181a1440bbc01a156d87af83ee3 (fen : Nat) :
    fine_ff808181a1440bbc01a156d87af83ee3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1440bbc01a156d87af83ee3 999999, fine_ff808181a1440bbc01a156d87af83ee3 1000000, fine_ff808181a1440bbc01a156d87af83ee3 10000000, fine_ff808181a1440bbc01a156d87af83ee3 10000001) =
    (false, true, true, false) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第四十二条　违反本条例规定，擅自迁移、拆除工业遗产的，由文物行政主管部门责令改正，处二十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_2c90e5bb64fa831301656601c87a06bf := inBand 20000000 50000000
theorem rule_2c90e5bb64fa831301656601c87a06bf (fen : Nat) :
    fine_2c90e5bb64fa831301656601c87a06bf fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_2c90e5bb64fa831301656601c87a06bf 19999999, fine_2c90e5bb64fa831301656601c87a06bf 20000000, fine_2c90e5bb64fa831301656601c87a06bf 50000000, fine_2c90e5bb64fa831301656601c87a06bf 50000001) =
    (false, true, true, false) := by decide

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文
第三十六条　寄件人、收件人对快递服务质量不满意的，可以向经营快递业务的企业投诉，经营快递业务的企业应当自接到投诉之日起七日内予以处理并将处理结果告知投诉人。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff80818182fdda2a018315daaee1298a := remaining .day 7
theorem rule_ff80818182fdda2a018315daaee1298a (used : Nat) :
    (∃ r : Int, left_ff80818182fdda2a018315daaee1298a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818182fdda2a018315daaee1298a .day 6, left_ff80818182fdda2a018315daaee1298a .day 7, left_ff80818182fdda2a018315daaee1298a .day 8, left_ff80818182fdda2a018315daaee1298a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第四十一条　违反本条例规定，侵占或者毁坏河道堤防、护岸、闸、坝等水工程的，由县级水行政主管部门责令其限期改正，采取补救措施，可以处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8080817282cc930172920e759e0b0b := inBand 2000000 5000000
theorem rule_ff8080817282cc930172920e759e0b0b (fen : Nat) :
    fine_ff8080817282cc930172920e759e0b0b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8080817282cc930172920e759e0b0b 1999999, fine_ff8080817282cc930172920e759e0b0b 2000000, fine_ff8080817282cc930172920e759e0b0b 5000000, fine_ff8080817282cc930172920e759e0b0b 5000001) =
    (false, true, true, false) := by decide

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文
第二十三条　损毁或者擅自移动陵区内设立的界桩及标志牌的，由保定清西陵保护区管理委员会或者公安机关予以制止，给予批评教育；造成损失的，责令恢复原状或者赔偿损失，可以处一百元以上二百元以下的罚款；情节较重的，处二百元以上五百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff80808175265dd401756e0ecf163bae := inBand 10000 20000
theorem rule_ff80808175265dd401756e0ecf163bae (fen : Nat) :
    fine_ff80808175265dd401756e0ecf163bae fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80808175265dd401756e0ecf163bae 9999, fine_ff80808175265dd401756e0ecf163bae 10000, fine_ff80808175265dd401756e0ecf163bae 20000, fine_ff80808175265dd401756e0ecf163bae 20001) =
    (false, true, true, false) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文
第四十四条　违反本条例规定，利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治。情节较轻的，处二十万元以上五十万元以下的罚款；情节较重的，处五十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016cd24b96924a2b := inBand 20000000 50000000
theorem rule_2c90e5ba6a291d8f016cd24b96924a2b (fen : Nat) :
    fine_2c90e5ba6a291d8f016cd24b96924a2b fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016cd24b96924a2b 19999999, fine_2c90e5ba6a291d8f016cd24b96924a2b 20000000, fine_2c90e5ba6a291d8f016cd24b96924a2b 50000000, fine_2c90e5ba6a291d8f016cd24b96924a2b 50000001) =
    (false, true, true, false) := by decide

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文
第二十四条　违反本条例规定，在景区内有下列行为的，由涞源白石山管理机构协同涞源县人民政府相关职能部门责令停止违法行为，并按照下列规定进行处罚：
（一）攀折林木花草的，由林业主管部门处五十元罚款；
（二）损毁或者擅自移动景区内设立的界碑及标志牌的，由林业主管部门责令恢复原状或者赔偿损失，处一百元以上二百元以下的罚款；情节较重的，处二百元以上五百元以下的罚款；
（三）在指定地点、区域外揽客、兜售商品的由市场监督管理部门处五十元以上一百元以下的罚款；情节严重的，处五百元以上一千元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff8081817cbadfae017ccb4102cd5467 := inBand 10000 20000
theorem rule_ff8081817cbadfae017ccb4102cd5467 (fen : Nat) :
    fine_ff8081817cbadfae017ccb4102cd5467 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081817cbadfae017ccb4102cd5467 9999, fine_ff8081817cbadfae017ccb4102cd5467 10000, fine_ff8081817cbadfae017ccb4102cd5467 20000, fine_ff8081817cbadfae017ccb4102cd5467 20001) =
    (false, true, true, false) := by decide

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文
第二十条　违反本条例规定，擅自移动或者毁坏禁牧标志、界桩、围栏等设施的，由市、县级人民政府自然资源主管部门责令其限期恢复原状；逾期不恢复原状的，应承担赔偿责任，并可处二百元以上五百元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8080817282cc930172920741060ada := inBand 20000 50000
theorem rule_ff8080817282cc930172920741060ada (fen : Nat) :
    fine_ff8080817282cc930172920741060ada fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8080817282cc930172920741060ada 19999, fine_ff8080817282cc930172920741060ada 20000, fine_ff8080817282cc930172920741060ada 50000, fine_ff8080817282cc930172920741060ada 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
