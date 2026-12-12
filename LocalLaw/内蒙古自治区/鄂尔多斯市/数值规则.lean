import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文
第三十二条　违反本条例第十四条规定，有下列行为之一的，按照下列规定处罚：
（一）损毁或者擅自移动文物保护单位标志的，损坏文物保护设施尚未造成严重后果的，由文物行政部门责令改正，给予警告，可以并处500元以下的罚款；
（二）擅自设置广告设施、修建人造景点的，由文物行政部门责令限期改正，逾期不改正或者造成严重后果的，处5万元以上50万元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def fine_ff80818199e72d6e019a289e72b06bd2 := inBand 5000000 50000000
theorem rule_ff80818199e72d6e019a289e72b06bd2 (fen : Nat) :
    fine_ff80818199e72d6e019a289e72b06bd2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818199e72d6e019a289e72b06bd2 4999999, fine_ff80818199e72d6e019a289e72b06bd2 5000000, fine_ff80818199e72d6e019a289e72b06bd2 50000000, fine_ff80818199e72d6e019a289e72b06bd2 50000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文
第二十三条　经营性停车场的经营者，应当自依法办理注册登记之日起十五日内，向所在地城市管理综合执法部门备案。
停车场经营者变更登记事项或者注销的，应当按照规定办理相关变更、注销登记，并自变更、注销登记之日起十五日内向原备案部门备案。
期限余量 · 「自依法办理注册登记之日起十五日内」
-/
def left_ff808181927f0e7b0194009522040333 := remaining .day 15
theorem rule_ff808181927f0e7b0194009522040333 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0194009522040333 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0194009522040333 .day 14, left_ff808181927f0e7b0194009522040333 .day 15, left_ff808181927f0e7b0194009522040333 .day 16, left_ff808181927f0e7b0194009522040333 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文
第二十条　养犬人信息变更、犬只体貌特征发生重大变化的，养犬人应当自变更事项发生之日起十五日内，向公安机关申请办理变更登记。
期限余量 · 「自变更事项发生之日起十五日内」
-/
def left_ff80818188c8adb8018923c6d9c927df := remaining .day 15
theorem rule_ff80818188c8adb8018923c6d9c927df (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb8018923c6d9c927df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188c8adb8018923c6d9c927df .day 14, left_ff80818188c8adb8018923c6d9c927df .day 15, left_ff80818188c8adb8018923c6d9c927df .day 16, left_ff80818188c8adb8018923c6d9c927df .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文
第四十七条　违反本条例第三十一条第二项规定，向公共场所、村庄街道倾倒生活污水的，由苏木乡镇人民政府给予警告，并责令限期改正；逾期不改正的，对单位处200元以上500元以下罚款，对个人处50元以上100元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff8081819ff541ea01a05722454f47b3 := inBand 20000 50000
theorem rule_ff8081819ff541ea01a05722454f47b3 (fen : Nat) :
    fine_ff8081819ff541ea01a05722454f47b3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a05722454f47b3 19999, fine_ff8081819ff541ea01a05722454f47b3 20000, fine_ff8081819ff541ea01a05722454f47b3 50000, fine_ff8081819ff541ea01a05722454f47b3 50001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文
第五十五条　违反本条例第二十九条规定，危险化学品生产、储存、使用单位未建立变更管理制度，未实施变更管理程序，未建立变更管理台账的，由市、旗区人民政府应急管理部门责令限期改正，处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_ff808181927f12760194009224c70d81 := inBand 1000000 3000000
theorem rule_ff808181927f12760194009224c70d81 (fen : Nat) :
    fine_ff808181927f12760194009224c70d81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f12760194009224c70d81 999999, fine_ff808181927f12760194009224c70d81 1000000, fine_ff808181927f12760194009224c70d81 3000000, fine_ff808181927f12760194009224c70d81 3000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文
第三十六条　违反本条例第二十二条规定，未按照规定进行临时绿化的，责令限期改正；逾期不改正的，处2000元以上2万元以下的罚款。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def fine_ff80818199e72c4f019a325550a52ee6 := inBand 200000 2000000
theorem rule_ff80818199e72c4f019a325550a52ee6 (fen : Nat) :
    fine_ff80818199e72c4f019a325550a52ee6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818199e72c4f019a325550a52ee6 199999, fine_ff80818199e72c4f019a325550a52ee6 200000, fine_ff80818199e72c4f019a325550a52ee6 2000000, fine_ff80818199e72c4f019a325550a52ee6 2000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文
第五十五条　违反本条例第二十四条规定，矿山企业在大风、沙尘、霾等气象条件下，未根据应急需要采取限产、停产等应急措施的，由市人民政府生态环境主管部门责令立即改正，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081819ff54ab801a05722a4b93a4f := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a05722a4b93a4f (fen : Nat) :
    fine_ff8081819ff54ab801a05722a4b93a4f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05722a4b93a4f 999999, fine_ff8081819ff54ab801a05722a4b93a4f 1000000, fine_ff8081819ff54ab801a05722a4b93a4f 10000000, fine_ff8081819ff54ab801a05722a4b93a4f 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文
第三十六条　违反本条例规定，有下列行为的，由市、旗区人民政府消防救援机构责令改正；拒不改正的，处200元以上1000元以下的罚款：
（一）遮挡、覆盖消防警示、指示标志；
（二）损坏电缆井、管道井的防火分隔；
（三）在电缆井、管道井、架空层、设备层、避难层、地下车库堆放杂物。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def fine_ff80818198a7eafa0198cf5d49474dfa := inBand 20000 100000
theorem rule_ff80818198a7eafa0198cf5d49474dfa (fen : Nat) :
    fine_ff80818198a7eafa0198cf5d49474dfa fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818198a7eafa0198cf5d49474dfa 19999, fine_ff80818198a7eafa0198cf5d49474dfa 20000, fine_ff80818198a7eafa0198cf5d49474dfa 100000, fine_ff80818198a7eafa0198cf5d49474dfa 100001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文
第四十条　违反本条例第十条第七项规定，在城市道路、公园、广场、住宅小区等场所散发商业广告，影响环境卫生的，由城市管理综合执法部门责令改正，处50元以上200元以下的罚款。
违反本条例第十条第八项规定，从建筑物、构筑物向外抛掷物品的，由城市管理综合执法部门责令改正，处50元以上500元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成他人人身、财产损害的，依法承担相应的责任。
违反本条例第十条第九项规定，擅自设置停车障碍，私占公共停车位的，由城市管理综合执法部门责令改正；逾期拒不改正的，对单位处500元以上2000元以下的罚款，对个人处50元以上200元以下的罚款。
违反本条例第十条第十项规定，大声喧哗、争吵谩骂不听劝阻的，由公安机关处50元以上200元以下的罚款。
违反本条例第十条第十一项规定，随地吐痰、便溺，乱扔果皮、包装物、纸屑、烟蒂、口香糖等废弃物的，由城市管理综合执法部门责令改正；拒不改正的，处50元以上200元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def fine_ff80818199e72c4f019a289f65467eca := inBand 50000 200000
theorem rule_ff80818199e72c4f019a289f65467eca (fen : Nat) :
    fine_ff80818199e72c4f019a289f65467eca fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818199e72c4f019a289f65467eca 49999, fine_ff80818199e72c4f019a289f65467eca 50000, fine_ff80818199e72c4f019a289f65467eca 200000, fine_ff80818199e72c4f019a289f65467eca 200001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文
第三十三条　行业协会、商会等社会组织和社会服务机构违反本条例第二十二条规定，没有法律、法规依据，强制或者变相强制民营经济组织参加考核、评比、评优、达标以及类似活动，或者借前述活动向民营经济组织收费或者变相收费的，由有关行政主管部门依照法律、法规规定，追究法律责任；尚无法律、法规规定的，责令退还所收取的费用，处5000元以上3万元以下罚款；情节严重的，处3万元以上10万元以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def fine_ff8081817c92df1f017ca1cdc2737bea := inBand 3000000 10000000
theorem rule_ff8081817c92df1f017ca1cdc2737bea (fen : Nat) :
    fine_ff8081817c92df1f017ca1cdc2737bea fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081817c92df1f017ca1cdc2737bea 2999999, fine_ff8081817c92df1f017ca1cdc2737bea 3000000, fine_ff8081817c92df1f017ca1cdc2737bea 10000000, fine_ff8081817c92df1f017ca1cdc2737bea 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文
第五十一条　违反本条例规定，取用水户未按照计划用水管理取用水的，由市、旗区人民政府水行政主管部门责令停止违法行为，限期改正，处2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff8081818b287dfc018b5110c76f4c5f := inBand 2000000 10000000
theorem rule_ff8081818b287dfc018b5110c76f4c5f (fen : Nat) :
    fine_ff8081818b287dfc018b5110c76f4c5f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818b287dfc018b5110c76f4c5f 1999999, fine_ff8081818b287dfc018b5110c76f4c5f 2000000, fine_ff8081818b287dfc018b5110c76f4c5f 10000000, fine_ff8081818b287dfc018b5110c76f4c5f 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文
第五十五条　违反本条例第二十四条第一款规定，未设置符合环保要求的全封闭的输煤、洗选煤、上煤系统的，由旗区以上人民政府能源主管部门责令改正，处10万元以上100万元以下罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def fine_ff8081819ff541ea01a05721d74947aa := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a05721d74947aa (fen : Nat) :
    fine_ff8081819ff541ea01a05721d74947aa fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05721d74947aa 9999999, fine_ff8081819ff541ea01a05721d74947aa 10000000, fine_ff8081819ff541ea01a05721d74947aa 100000000, fine_ff8081819ff541ea01a05721d74947aa 100000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文
第二十三条　电梯维护保养单位开展电梯维护保养业务前，应当将单位名称、主要负责人、资质范围、办公地点、取得相应资格证书的本单位作业人员、应急救援电话号码等信息告知开展业务所在地旗区人民政府市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内办理变更手续。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8081818073c85f018092079fe85aa9 := remaining .day 10
theorem rule_ff8081818073c85f018092079fe85aa9 (used : Nat) :
    (∃ r : Int, left_ff8081818073c85f018092079fe85aa9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818073c85f018092079fe85aa9 .day 9, left_ff8081818073c85f018092079fe85aa9 .day 10, left_ff8081818073c85f018092079fe85aa9 .day 11, left_ff8081818073c85f018092079fe85aa9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文
第四十三条　违反本条例第二十一条第三项规定，采矿权人在土建施工过程中未采取水土保持临时防护措施的，由市、旗区人民政府水行政主管部门责令限期改正；逾期不改正的，处3万元以上30万元以下的罚款。
罚款区间 · 「3万元以上30万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05723a07347cc := inBand 3000000 30000000
theorem rule_ff8081819ff541ea01a05723a07347cc (fen : Nat) :
    fine_ff8081819ff541ea01a05723a07347cc fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05723a07347cc 2999999, fine_ff8081819ff541ea01a05723a07347cc 3000000, fine_ff8081819ff541ea01a05723a07347cc 30000000, fine_ff8081819ff541ea01a05723a07347cc 30000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文
第三十条　违反本条例第十一条第二款规定，阿尔巴斯绒山羊重点保种养殖场（户）、保种场使用不符合种用标准的阿尔巴斯绒山羊种羊或者引入其他品种的种羊与阿尔巴斯绒山羊进行杂交的，由旗区人民政府农牧主管部门责令停止违法行为，没收种羊和违法所得；违法所得在5000元以上的，并处违法所得一倍以上二倍以下罚款；没有违法所得或者违法所得不足5000元的，并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081818f19d3bc018f609315e05128 := inBand 100000 500000
theorem rule_ff8081818f19d3bc018f609315e05128 (fen : Nat) :
    fine_ff8081818f19d3bc018f609315e05128 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818f19d3bc018f609315e05128 99999, fine_ff8081818f19d3bc018f609315e05128 100000, fine_ff8081818f19d3bc018f609315e05128 500000, fine_ff8081818f19d3bc018f609315e05128 500001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文
第三十三条　违反本条例第二十条第三项规定，在集中式饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓、露营、野炊或者其他可能污染饮用水水体的行为的，由生态环境主管部门责令停止违法行为，处2万元以上10万元以下的罚款。个人在集中式饮用水水源一级保护区内游泳、垂钓、露营、野炊或者从事其他可能污染饮用水水体的行为的，由生态环境主管部门责令停止违法行为，可以处500元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff8081819ff54a6401a057231cbf7cfb := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a057231cbf7cfb (fen : Nat) :
    fine_ff8081819ff54a6401a057231cbf7cfb fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a057231cbf7cfb 1999999, fine_ff8081819ff54a6401a057231cbf7cfb 2000000, fine_ff8081819ff54a6401a057231cbf7cfb 10000000, fine_ff8081819ff54a6401a057231cbf7cfb 10000001) =
    (false, true, true, false) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文
第三十八条　违反本条例第九条规定，擅自移动、损毁依法设立的界桩的，由旗区人民政府水行政主管部门责令改正，恢复原状，并处200元以上2000元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def fine_ff8081819ff54a6401a05723fa9c7d2b := inBand 20000 200000
theorem rule_ff8081819ff54a6401a05723fa9c7d2b (fen : Nat) :
    fine_ff8081819ff54a6401a05723fa9c7d2b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a05723fa9c7d2b 19999, fine_ff8081819ff54a6401a05723fa9c7d2b 20000, fine_ff8081819ff54a6401a05723fa9c7d2b 200000, fine_ff8081819ff54a6401a05723fa9c7d2b 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
