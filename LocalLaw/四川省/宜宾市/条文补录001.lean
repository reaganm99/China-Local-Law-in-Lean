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

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文
第二十三条　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见，并按照有关规定，将法规草案及相关说明材料向社会公布，征求意见。
有下列情形之一的，应当依法举行听证：
（一）新设行政许可、行政处罚、行政强制措施的；
（二）存在重大意见分歧或者涉及利益关系重大调整的；
（三）其他涉及行政管理部门与管理相对人之间重大利害关系的。
任一情形 · 「有下列情形之一的，应当依法举行听证：」
-/
def check_6debdb6cee23_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6debdb6cee23_23 (x1 x2 x3 : Bool) :
    check_6debdb6cee23_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6debdb6cee23_23, and_assoc]
example : (check_6debdb6cee23_23 false false false, check_6debdb6cee23_23 false false true, check_6debdb6cee23_23 true false false) =
    (false, true, true) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文
第五十七条　市人民政府制定的规章，应当在公布后的三十日内，报市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
日数余量 · 「三十日内」
-/
def check_6debdb6cee23_57 := remaining .day 30
theorem rule_6debdb6cee23_57 (used : Nat) :
    (∃ r : Int, check_6debdb6cee23_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6debdb6cee23_57 .day 29, check_6debdb6cee23_57 .day 30, check_6debdb6cee23_57 .day 31, check_6debdb6cee23_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文
第六十条　市人民代表大会专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规和本省、市的地方性法规相抵触，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；也可以由法制委员会与有关的专门委员会、常务委员会工作机构召开联合审查会议，要求制定机关到会说明情况，再向制定机关提出书面审查意见。制定机关应当在三十日内研究提出是否修改或者废止的意见，并向市人民代表大会法制委员会、有关的专门委员会或者常务委员会工作机构反馈。
日数余量 · 「三十日内」
-/
def check_6debdb6cee23_60 := remaining .day 30
theorem rule_6debdb6cee23_60 (used : Nat) :
    (∃ r : Int, check_6debdb6cee23_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6debdb6cee23_60 .day 29, check_6debdb6cee23_60 .day 30, check_6debdb6cee23_60 .day 31, check_6debdb6cee23_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第二十四条　禁止实施下列行为：
（一）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧农村生活垃圾；
（二）将城镇生活垃圾、建筑垃圾等向指定场所以外的农村转移、倾倒、填埋；
（三）擅自关闭、闲置或者拆除农村生活垃圾收集、转运、处置设施、场所；
（四）毁损、占用农村生活垃圾处理设施；
（五）法律法规禁止的其他行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_b4f1c5c264b9_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b4f1c5c264b9_24 (x1 x2 x3 x4 x5 : Bool) :
    check_b4f1c5c264b9_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b4f1c5c264b9_24, and_assoc]
example : (check_b4f1c5c264b9_24 false false false false false, check_b4f1c5c264b9_24 false false false false true, check_b4f1c5c264b9_24 true false false false false) =
    (false, true, true) := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第二十九条　在分散式饮用水水源保护区域内，禁止下列行为：
（一）修建渗水的厕所、化粪池和渗水坑；
（二）设立粪便、生活垃圾的收集、转运站；
（三）堆放医疗垃圾、有毒有害物质，设立有毒、有害化学物品仓库、堆栈；
（四）施用农药，随意丢弃和处置农药包装物及清洗器械；
（五）建设畜禽养殖设施；
（六）建设排放污染物的建设项目；
（七）从事洗涤、旅游、水产养殖或者其他可能污染饮用水水体的活动；
（八）法律法规禁止的其他行为。
禁止行为 · 「在分散式饮用水水源保护区域内，禁止下列行为：」
-/
def check_b4f1c5c264b9_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b4f1c5c264b9_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b4f1c5c264b9_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b4f1c5c264b9_29, and_assoc]
example : (check_b4f1c5c264b9_29 false false false false false false false false, check_b4f1c5c264b9_29 false false false false false false false true, check_b4f1c5c264b9_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第四十六条　违反本条例第二十六条第三款规定，擅自移动、占用、损毁、涂改分散式饮用水水源保护区域保护标志的，由生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_b4f1c5c264b9_46 := inBand 100000 200000
theorem rule_b4f1c5c264b9_46 (fen : Nat) :
    check_b4f1c5c264b9_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_b4f1c5c264b9_46 99999, check_b4f1c5c264b9_46 100000, check_b4f1c5c264b9_46 200000, check_b4f1c5c264b9_46 200001) =
    (false, true, true, false) := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第四十七条　违反本条例第三十五条规定，在污水处理设施覆盖范围内不按规定将日常生活产生的污水排入污水处理设施的，由生态环境主管部门责令改正，给予警告或者通报批评；逾期不改正或者造成严重后果的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_b4f1c5c264b9_47 := inBand 100000 500000
theorem rule_b4f1c5c264b9_47 (fen : Nat) :
    check_b4f1c5c264b9_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b4f1c5c264b9_47 99999, check_b4f1c5c264b9_47 100000, check_b4f1c5c264b9_47 500000, check_b4f1c5c264b9_47 500001) =
    (false, true, true, false) := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第四十八条　违反本条例第三十八条第二款规定，畜禽养殖专业户未按规定配套建设相应的畜禽养殖污染防治设施或者建设的上述配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，可以处五百元以上一万元以下的罚款。
罚款区间 · 「五百元以上一万元以下的罚款」
-/
def check_b4f1c5c264b9_48 := inBand 50000 1000000
theorem rule_b4f1c5c264b9_48 (fen : Nat) :
    check_b4f1c5c264b9_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_b4f1c5c264b9_48 49999, check_b4f1c5c264b9_48 50000, check_b4f1c5c264b9_48 1000000, check_b4f1c5c264b9_48 1000001) =
    (false, true, true, false) := by decide

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文
第五十二条　违反本条例第二十三条规定，在南广河流域水生生物保护区从事生产性捕捞，或者在南广河干流及一级支流等重点水域禁捕期间从事天然渔业资源的生产性捕捞的，由市人民政府、南广河流域县级人民政府农业农村主管部门没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处一万元以上五万元以下罚款；采取电鱼、毒鱼、炸鱼等方式捕捞，或者有其他严重情节的，并处五万元以上五十万元以下罚款。
收购、加工、销售前款规定的渔获物的，由市人民政府、南广河流域县级人民政府农业农村、市场监督管理等部门按照职责分工，没收渔获物及其制品和违法所得，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销相关生产经营许可证或者责令关闭。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3e0cae0666fa_52 := inBand 1000000 5000000
theorem rule_3e0cae0666fa_52 (fen : Nat) :
    check_3e0cae0666fa_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3e0cae0666fa_52 999999, check_3e0cae0666fa_52 1000000, check_3e0cae0666fa_52 5000000, check_3e0cae0666fa_52 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文
第五十三条　违反本条例第三十七条第三款规定，在污水集中处理设施及配套管网已覆盖的区域内的单位和个人，未按照国家有关规定将污水排入公共排水管网，在城镇规划区范围的，由市人民政府、南广河流域县级人民政府住房城乡建设主管部门依照《城镇排水与污水处理条例》等法律法规的规定查处；在乡村规划区范围的，由市人民政府生态环境主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3e0cae0666fa_53 := inBand 50000 500000
theorem rule_3e0cae0666fa_53 (fen : Nat) :
    check_3e0cae0666fa_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3e0cae0666fa_53 49999, check_3e0cae0666fa_53 50000, check_3e0cae0666fa_53 500000, check_3e0cae0666fa_53 500001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第三十一条　禁止下列行为：
（一）擅自占压地下管线及其养护管理通道进行建设活动；
（二）损坏、占用、擅自迁移地下管线；
（三）擅自移动、覆盖、涂改、拆除、损坏地下管线的安全警示标志；
（四）在地下管线保护范围内排放腐蚀性液体、气体，堆放易燃、易爆、有腐蚀性的物质以及垃圾，种植深根性植物；
（五）擅自接驳地下管线；
（六）其他危及地下管线安全、妨碍地下管线正常运行的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_5791222809b9_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5791222809b9_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5791222809b9_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5791222809b9_31, and_assoc]
example : (check_5791222809b9_31 false false false false false false, check_5791222809b9_31 false false false false false true, check_5791222809b9_31 true false false false false false) =
    (false, true, true) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第三十五条　地下管线工程竣工验收六个月内，地下管线建设单位向城建档案管理机构移交档案资料。
地下管线迁移、变更、废弃的，产权单位应当将迁移、变更、废弃部分的地下管线档案资料修改、补充到本单位的地下管线信息系统，并在迁移、变更、废弃之日起六十日内，将修改后的专业图及有关档案资料移交城建档案管理机构。
档案资料应当符合建设工程文件归档整理规范。
日数余量 · 「六十日内」
-/
def check_5791222809b9_35 := remaining .day 60
theorem rule_5791222809b9_35 (used : Nat) :
    (∃ r : Int, check_5791222809b9_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_5791222809b9_35 .day 59, check_5791222809b9_35 .day 60, check_5791222809b9_35 .day 61, check_5791222809b9_35 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十二条　违反本条例第二十一条规定，主体工程建设单位不履行相应职责的，由住房城乡建设主管部门责令限期改正，可以处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_5791222809b9_42 := inBand 2000000 5000000
theorem rule_5791222809b9_42 (fen : Nat) :
    check_5791222809b9_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_5791222809b9_42 1999999, check_5791222809b9_42 2000000, check_5791222809b9_42 5000000, check_5791222809b9_42 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十三条　违反本条例第二十二条规定，地下管线施工单位不履行相应职责的，由住房城乡建设主管部门责令限期改正，可以处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_5791222809b9_43 := inBand 2000000 5000000
theorem rule_5791222809b9_43 (fen : Nat) :
    check_5791222809b9_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_5791222809b9_43 1999999, check_5791222809b9_43 2000000, check_5791222809b9_43 5000000, check_5791222809b9_43 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十四条　违反本条例第二十四条规定，地下管线工程建设单位未按照要求设置相关标识或者辅助探测装置的，由住房城乡建设行政主管部门责令限期改正，逾期不改正的，处五千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5791222809b9_44 := inBand 500000 2000000
theorem rule_5791222809b9_44 (fen : Nat) :
    check_5791222809b9_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5791222809b9_44 499999, check_5791222809b9_44 500000, check_5791222809b9_44 2000000, check_5791222809b9_44 2000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十六条　违反本条例第三十条规定，地下管线产权、管理单位未按要求废弃地下管线的，由城乡规划主管部门责令限期改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_5791222809b9_46 := inBand 200000 2000000
theorem rule_5791222809b9_46 (fen : Nat) :
    check_5791222809b9_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5791222809b9_46 199999, check_5791222809b9_46 200000, check_5791222809b9_46 2000000, check_5791222809b9_46 2000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十七条　违反本条例第三十一条规定，危及地下管线安全或者妨碍地下管线正常运行的，由有关主管部门责令限期改正；逾期不改正或者造成严重后果的，对单位处二万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5791222809b9_47 := inBand 2000000 10000000
theorem rule_5791222809b9_47 (fen : Nat) :
    check_5791222809b9_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5791222809b9_47 1999999, check_5791222809b9_47 2000000, check_5791222809b9_47 10000000, check_5791222809b9_47 10000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十八条　违反本条例第三十五条规定，地下管线建设单位、地下管线产权、管理单位未按要求移交地下管线档案资料的，由城乡规划主管部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_5791222809b9_48 := inBand 1000000 10000000
theorem rule_5791222809b9_48 (fen : Nat) :
    check_5791222809b9_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5791222809b9_48 999999, check_5791222809b9_48 1000000, check_5791222809b9_48 10000000, check_5791222809b9_48 10000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文
第二十七条　修剪公园绿地、广场绿地、防护绿地、附属绿地等公共区域内树木的，应当执行树木修剪技术规范，不得过度、超强度修剪，不得毁坏树木。
管理养护责任人应当定期检查树木生长情况。有下列情形之一的，应当按照兼顾公共安全和树木正常生长的原则及时组织修剪：
（一）因树木生长严重影响他人采光、通风，且利害关系人提出修剪要求的；
（二）遮蔽道路照明设施，遮挡交通信号灯、交通标志标线或者监控设备的；
（三）影响架空线、管线、交通设施等公共设施使用安全或者交通秩序管理的；
（四）树木自身养护需要的；
（五）存在其他安全隐患的。
因不可抗力致使树木倾倒危及公共安全的，管理养护责任人或者其他有关单位可以先行修剪或者扶正，及时排除安全隐患，并在三个工作日内报告城镇绿化建设管理主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_861b96fa9ff0_27 := remaining .workday 3
theorem rule_861b96fa9ff0_27 (used : Nat) :
    (∃ r : Int, check_861b96fa9ff0_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_861b96fa9ff0_27 .workday 2, check_861b96fa9ff0_27 .workday 3, check_861b96fa9ff0_27 .workday 4, check_861b96fa9ff0_27 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文
第二十八条　任何单位和个人不得擅自移植城镇树木，因城镇建设、居住安全和设施安全等原因确需移植树木的，应当按照下列规定办理：
（一）一处移植胸径六厘米以上且不足二十厘米树木或者一处移植胸径二十厘米以上且不足二十株树木的，由所在地县级人民政府城镇绿化建设管理主管部门批准；
（二）一处移植胸径二十厘米以上且二十株以上树木的，报所在地县级人民政府城镇绿化建设管理主管部门批准；县级人民政府城镇绿化建设管理主管部门批准前应当组织专家进行论证，或者召开听证会听取社会公众意见，批准后五个工作日内报市人民政府城镇绿化建设管理主管部门备案。
移植前款规定树木的，同一建设项目及其附属工程为一处，应当按照规划确定的范围一次性报批。
经批准移植树木未成活的，应当进行补植或者采取其他补救措施。
城镇绿化建设管理主管部门应当对批准移植的树木建立台账。
工作日数余量 · 「五个工作日内」
-/
def check_861b96fa9ff0_28 := remaining .workday 5
theorem rule_861b96fa9ff0_28 (used : Nat) :
    (∃ r : Int, check_861b96fa9ff0_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_861b96fa9ff0_28 .workday 4, check_861b96fa9ff0_28 .workday 5, check_861b96fa9ff0_28 .workday 6, check_861b96fa9ff0_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文
第三十四条　禁止在城镇绿地内从事下列行为：
（一）穿行绿篱、爬树、摇树、攀枝、采花、采果、剥皮、摘笋或者刻划树木；
（二）采用钉钉子等损害树木的方式固定树木以及在树木上架电线、拴绳挂物或者拴系牲畜；
（三）倾倒热水、热油、化学品、垃圾污物或者其他损害树木正常生长的物质；
（四）取土、挖沙、采石、铲草、捕鸟、葬坟、饲养畜禽或者种植蔬菜；
（五）停放车辆、堆放物料、倚树堆物搭棚或者圈围树木；
（六）其他损害城镇绿化的行为。
禁止行为 · 「禁止在城镇绿地内从事下列行为：」
-/
def check_861b96fa9ff0_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_861b96fa9ff0_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_861b96fa9ff0_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_861b96fa9ff0_34, and_assoc]
example : (check_861b96fa9ff0_34 false false false false false false, check_861b96fa9ff0_34 false false false false false true, check_861b96fa9ff0_34 true false false false false false) =
    (false, true, true) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文
第四十四条　在城镇绿地从事本条例第三十四条规定各项行为之一的，由城镇绿化建设管理主管部门责令改正；拒不改正的，可以按照下列规定处理：
（一）有第一项规定行为之一的，处以五十元的罚款；
（二）有第二项规定行为之一的，处以二百元的罚款；
（三）有第三项、第四项规定行为之一的，处以五百元的罚款；
（四）有第五项规定行为之一的，处以五百元以上二千元以下的罚款。
前款规定行为，造成树木损坏、绿地毁坏等严重后果的，由城镇绿化建设管理主管部门依照《四川省城市园林绿化条例》等法律法规的规定处理。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_861b96fa9ff0_44 := inBand 50000 200000
theorem rule_861b96fa9ff0_44 (fen : Nat) :
    check_861b96fa9ff0_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_861b96fa9ff0_44 49999, check_861b96fa9ff0_44 50000, check_861b96fa9ff0_44 200000, check_861b96fa9ff0_44 200001) =
    (false, true, true, false) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文
第四十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_861b96fa9ff0_47 := reached 20240301
theorem rule_861b96fa9ff0_47 (d : Nat) (h : check_861b96fa9ff0_47 d) (later : Nat) (le : d ≤ later) :
    check_861b96fa9ff0_47 later := reached_later h le
example : ¬ check_861b96fa9ff0_47 20240229 ∧ check_861b96fa9ff0_47 20240301 := by
  unfold check_861b96fa9ff0_47 reached
  decide

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文
第十八条　有下列情形之一的，道路临时停车泊位应当及时调整：
（一）周边机动车停车设施能够满足停车需求的；
（二）道路临时停车泊位影响行人、车辆正常通行的；
（三）建设城镇基础设施或者其他公共项目需要的；
（四）法律法规规定需要调整的其他情形。
任一情形 · 「有下列情形之一的，道路临时停车泊位应当及时调整：」
-/
def check_2cebf5a3fb07_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2cebf5a3fb07_18 (x1 x2 x3 x4 : Bool) :
    check_2cebf5a3fb07_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2cebf5a3fb07_18, and_assoc]
example : (check_2cebf5a3fb07_18 false false false false, check_2cebf5a3fb07_18 false false false true, check_2cebf5a3fb07_18 true false false false) =
    (false, true, true) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文
第三十一条　李庄古镇保护范围内禁止下列行为：
（一）擅自挖掘或者更改沟渠、水井，擅自修改通行道路、铺设管线等；
（二）擅自占道经营、流动经营；
（三）临街搭设灵堂、晾晒衣物、乱堆乱放物品；
（四）在非指定地点倾倒垃圾等废弃物，违反规定排放生活污水和生产废水；
（五）露天烧烤或者燃用高污染燃料；
（六）燃放烟花爆竹、孔明灯；
（七）在核心保护区饲养家禽家畜；
（八）其他法律法规禁止的行为。
禁止行为 · 「李庄古镇保护范围内禁止下列行为：」
-/
def check_d25f127fa427_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d25f127fa427_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d25f127fa427_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d25f127fa427_31, and_assoc]
example : (check_d25f127fa427_31 false false false false false false false false, check_d25f127fa427_31 false false false false false false false true, check_d25f127fa427_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文
第四十一条　违反本条例第十六条规定，不按照修缮规范开展修缮活动的，由李庄古镇景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，可以并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_d25f127fa427_41 := inBand 1000000 10000000
theorem rule_d25f127fa427_41 (fen : Nat) :
    check_d25f127fa427_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d25f127fa427_41 999999, check_d25f127fa427_41 1000000, check_d25f127fa427_41 10000000, check_d25f127fa427_41 10000001) =
    (false, true, true, false) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文
第四十二条　违反本条例第二十三条规定，安装遮雨棚、遮阳棚、太阳能板、水箱、安全栏网、空调等设施设备，或者店铺招牌、旗幌、门面装修、室外灯具款式和照明光色等，与李庄古镇风貌不协调的，由李庄古镇景区管理机构责令限期改正或者拆除，可以并处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_d25f127fa427_42 := inBand 50000 200000
theorem rule_d25f127fa427_42 (fen : Nat) :
    check_d25f127fa427_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d25f127fa427_42 49999, check_d25f127fa427_42 50000, check_d25f127fa427_42 200000, check_d25f127fa427_42 200001) =
    (false, true, true, false) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文
第四十三条　违反本条例第三十一条第三项规定，临街搭设灵堂、晾晒衣物、乱堆乱放物品的，由李庄古镇景区管理机构责令改正或者清除；情节严重或者造成严重后果的，并处个人五十元以上二百元以下罚款，单位五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d25f127fa427_43 := inBand 5000 20000
theorem rule_d25f127fa427_43 (fen : Nat) :
    check_d25f127fa427_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d25f127fa427_43 4999, check_d25f127fa427_43 5000, check_d25f127fa427_43 20000, check_d25f127fa427_43 20001) =
    (false, true, true, false) := by decide

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文
第二十五条　违反本条例第二十三条第一款规定，擅自挖掘、拆除、改动、侵占、损毁海绵城市设施及其配套检测设备的，由住房城乡建设、水行政、城市管理等主管部门依照法定职责责令限期改正；逾期未改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bc812ecb41d5_25 := inBand 1000000 5000000
theorem rule_bc812ecb41d5_25 (fen : Nat) :
    check_bc812ecb41d5_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bc812ecb41d5_25 999999, check_bc812ecb41d5_25 1000000, check_bc812ecb41d5_25 5000000, check_bc812ecb41d5_25 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文
第二十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_bc812ecb41d5_28 := reached 20260101
theorem rule_bc812ecb41d5_28 (d : Nat) (h : check_bc812ecb41d5_28 d) (later : Nat) (le : d ≤ later) :
    check_bc812ecb41d5_28 later := reached_later h le
example : ¬ check_bc812ecb41d5_28 20251231 ∧ check_bc812ecb41d5_28 20260101 := by
  unfold check_bc812ecb41d5_28 reached
  decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第十五条　电动自行车应当经公安机关交通管理部门登记，取得电动自行车号牌和行驶证后方可上道路行驶。
新购电动自行车自购车之日起三十日内，可以凭购车发票等车辆来历证明和产品合格证，临时上道路行驶。
已经登记的电动自行车所有权发生变更转让的，或者因报废、损毁、遗失等原因不再上道路行驶的，电动自行车所有人应当向公安机关交通管理部门申请办理变更转让登记或者注销登记。
本条例施行前购买或者以其他方式合法取得的电动自行车，应当在国家规定期限内完成注册登记、安装号牌。
日数余量 · 「自行车自购车之日起三十日内」
-/
def check_9c7c73fd3ca0_15 := remaining .day 30
theorem rule_9c7c73fd3ca0_15 (used : Nat) :
    (∃ r : Int, check_9c7c73fd3ca0_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9c7c73fd3ca0_15 .day 29, check_9c7c73fd3ca0_15 .day 30, check_9c7c73fd3ca0_15 .day 31, check_9c7c73fd3ca0_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第十八条　驾驶电动自行车上道路行驶，不得有下列行为：
（一）超速行驶；
（二）醉酒驾驶；
（三）驾驶非法改装、拼装、加装的电动自行车上道路行驶；
（四）使用手持电话或其他妨碍驾驶安全的行为；
（五）法律法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车上道路行驶，不得有下列行为：」
-/
def check_9c7c73fd3ca0_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9c7c73fd3ca0_18 (x1 x2 x3 x4 x5 : Bool) :
    check_9c7c73fd3ca0_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9c7c73fd3ca0_18, and_assoc]
example : (check_9c7c73fd3ca0_18 false false false false false, check_9c7c73fd3ca0_18 false false false false true, check_9c7c73fd3ca0_18 true false false false false) =
    (false, true, true) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第二十四条　电动自行车停放与充电应当符合消防安全要求，不得有下列行为：
（一）在建筑物的公共门厅、疏散通道、安全出口、楼梯间、消防车通道等区域停放电动自行车，或者为电动自行车及其蓄电池充电；
（二）携带电动自行车及其蓄电池进入电梯轿厢或者楼梯间；
（三）违反安全用电要求，乱拉电线为电动自行车及其蓄电池充电；
（四）其他违反消防安全规定的行为。
禁止行为 · 「电动自行车停放与充电应当符合消防安全要求，不得有下列行为：」
-/
def check_9c7c73fd3ca0_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9c7c73fd3ca0_24 (x1 x2 x3 x4 : Bool) :
    check_9c7c73fd3ca0_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9c7c73fd3ca0_24, and_assoc]
example : (check_9c7c73fd3ca0_24 false false false false, check_9c7c73fd3ca0_24 false false false true, check_9c7c73fd3ca0_24 true false false false) =
    (false, true, true) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第二十八条　违反本条例第十一条规定，非法从事改装、拼装、加装电动自行车经营性活动的，由市场监督管理部门处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9c7c73fd3ca0_28 := inBand 200000 1000000
theorem rule_9c7c73fd3ca0_28 (fen : Nat) :
    check_9c7c73fd3ca0_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9c7c73fd3ca0_28 199999, check_9c7c73fd3ca0_28 200000, check_9c7c73fd3ca0_28 1000000, check_9c7c73fd3ca0_28 1000001) =
    (false, true, true, false) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第二十九条　违反本条例第十六条规定，伪造、变造电动自行车号牌和行驶证的，由公安机关交通管理部门收缴伪造、变造的电动自行车号牌和行驶证，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9c7c73fd3ca0_29 := inBand 50000 100000
theorem rule_9c7c73fd3ca0_29 (fen : Nat) :
    check_9c7c73fd3ca0_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9c7c73fd3ca0_29 49999, check_9c7c73fd3ca0_29 50000, check_9c7c73fd3ca0_29 100000, check_9c7c73fd3ca0_29 100001) =
    (false, true, true, false) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第三十一条　违反本条例第二十三条规定，在道路以内乱停乱放电动自行车的，由公安机关交通管理部门责令改正；拒不改正的，处五元以上五十元以下罚款；驾驶人不在现场的，可以就近搬移至不妨碍交通的地点，并及时告知电动自行车所有人。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_9c7c73fd3ca0_31 := inBand 500 5000
theorem rule_9c7c73fd3ca0_31 (fen : Nat) :
    check_9c7c73fd3ca0_31 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_9c7c73fd3ca0_31 499, check_9c7c73fd3ca0_31 500, check_9c7c73fd3ca0_31 5000, check_9c7c73fd3ca0_31 5001) =
    (false, true, true, false) := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第三十二条　违反本条例第二十四条第一项、第二项规定，在建筑物的公共门厅、疏散通道、安全出口、楼梯间、消防车通道等区域停放电动自行车或者为电动自行车及其蓄电池充电，携带电动自行车及其蓄电池进入电梯轿厢或者楼梯间的，由消防救援部门责令改正，对单位处五千元以上五万元以下罚款，对个人处警告，拒不改正的，处五百元以下罚款。
违反本条例第二十四条第三项规定，违反安全用电要求，乱拉电线为电动自行车及其蓄电池充电的，由消防救援部门责令改正；拒不改正的，对单位处二百元以上二千元以下罚款，对个人处一百元以下罚款。
违反本条例第二十六条第一款规定，电动自行车充电场所管理者未履行消防安全职责的，由消防救援部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_9c7c73fd3ca0_32 := inBand 500000 5000000
theorem rule_9c7c73fd3ca0_32 (fen : Nat) :
    check_9c7c73fd3ca0_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_9c7c73fd3ca0_32 499999, check_9c7c73fd3ca0_32 500000, check_9c7c73fd3ca0_32 5000000, check_9c7c73fd3ca0_32 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文
第三十二条　违反本条例规定的下列行为，造成损失的依法承担赔偿责任，并由翠屏山保护管理机构按照下列规定予以处罚：
（一）刻划、污损文物古迹，情节轻微的，给予警告，可以并处二百元以下罚款；
（二）损毁或者擅自移动区域内公共服务设施、设备及各种标志的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（三）在吸烟区外吸烟，在非宗教活动场所焚烧香蜡纸烛，在野外用火、燃放烟花爆竹的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（四）乱拉乱接电源线等管线的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（五）擅自采摘、采挖花草、树木、药材等植物的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（六）新建、改建、扩建坟墓的，责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_17c773133541_32 := inBand 100000 1000000
theorem rule_17c773133541_32 (fen : Nat) :
    check_17c773133541_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_17c773133541_32 99999, check_17c773133541_32 100000, check_17c773133541_32 1000000, check_17c773133541_32 1000001) =
    (false, true, true, false) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文
第三十五条　违反本条例第二十五条第八项、第二十九条的规定，不按规定的地点、时限和经批准的范围经营或者擅自摆摊设点、兜售物品的，由翠屏山保护管理机构责令改正；拒不改正的，代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并处个人五十元以上二百元以下罚款，单位五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_17c773133541_35 := inBand 5000 20000
theorem rule_17c773133541_35 (fen : Nat) :
    check_17c773133541_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_17c773133541_35 4999, check_17c773133541_35 5000, check_17c773133541_35 20000, check_17c773133541_35 20001) =
    (false, true, true, false) := by decide

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文
第二十七条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_e092c89d0bea_27 := reached 20251001
theorem rule_e092c89d0bea_27 (d : Nat) (h : check_e092c89d0bea_27 d) (later : Nat) (le : d ≤ later) :
    check_e092c89d0bea_27 later := reached_later h le
example : ¬ check_e092c89d0bea_27 20250930 ∧ check_e092c89d0bea_27 20251001 := by
  unfold check_e092c89d0bea_27 reached
  decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文
第三十四条　蜀南竹海风景名胜区内的经营者应当文明经商、依法经营，不得有下列行为：
（一）采取拉客、揽客等方式兜售商品或者提供服务；
（二）改变或者超过与蜀南竹海风景名胜区管理机构合同约定进行经营；
（三）法律法规规定的其他禁止行为。
禁止行为 · 「蜀南竹海风景名胜区内的经营者应当文明经商、依法经营，不得有下列行为：」
-/
def check_f07a1a038f03_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f07a1a038f03_34 (x1 x2 x3 : Bool) :
    check_f07a1a038f03_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f07a1a038f03_34, and_assoc]
example : (check_f07a1a038f03_34 false false false, check_f07a1a038f03_34 false false true, check_f07a1a038f03_34 true false false) =
    (false, true, true) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文
第三十条　查处机关、相关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处理：
（一）未履行日常巡查职责的，或者发现违法建设不报告、不制止的；
（二）接到投诉举报后未按照规定处理的；
（三）不履行或者不正确履行违法建设查处职责的；
（四）未按照规定履行协助、配合职责，对属于本部门的职责推诿、拖延或者拒绝履行的；
（五）其他玩忽职守、滥用职权、徇私舞弊的情形。
任一情形 · 「查处机关、相关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人依法给予处理：」
-/
def check_dbf9364c4ded_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dbf9364c4ded_30 (x1 x2 x3 x4 x5 : Bool) :
    check_dbf9364c4ded_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dbf9364c4ded_30, and_assoc]
example : (check_dbf9364c4ded_30 false false false false false, check_dbf9364c4ded_30 false false false false true, check_dbf9364c4ded_30 true false false false false) =
    (false, true, true) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文
第三十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_dbf9364c4ded_33 := reached 20250101
theorem rule_dbf9364c4ded_33 (d : Nat) (h : check_dbf9364c4ded_33 d) (later : Nat) (le : d ≤ later) :
    check_dbf9364c4ded_33 later := reached_later h le
example : ¬ check_dbf9364c4ded_33 20241231 ∧ check_dbf9364c4ded_33 20250101 := by
  unfold check_dbf9364c4ded_33 reached
  decide

end LocalLaw.Supplement
