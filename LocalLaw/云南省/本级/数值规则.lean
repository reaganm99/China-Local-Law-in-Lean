import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文
第二十八条　违反本条例第二十二条第二款规定的，由三江并流管理机构责令限期改正，没收违法所得，并处1000元以上1万元以下罚款；逾期不改的，依法予以取缔。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127c8224b0902 := inBand 100000 1000000
theorem rule_4028abcc61277793016127c8224b0902 (fen : Nat) :
    fine_4028abcc61277793016127c8224b0902 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c8224b0902 99999, fine_4028abcc61277793016127c8224b0902 100000, fine_4028abcc61277793016127c8224b0902 1000000, fine_4028abcc61277793016127c8224b0902 1000001) =
    (false, true, true, false) := by decide

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文
第十九条　专业技术人员接受继续教育的权利受到侵害时，有权向所在单位的上级主管部门或人事行政部门提出申诉。接受申诉的部门应当在收到申诉之日起30日内作出处理决定，并答复本人。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016127d1e7971176 := remaining .day 30
theorem rule_4028abcc61277793016127d1e7971176 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d1e7971176 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d1e7971176 .day 29, left_4028abcc61277793016127d1e7971176 .day 30, left_4028abcc61277793016127d1e7971176 .day 31, left_4028abcc61277793016127d1e7971176 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文
第十九条　个体工商户和私营企业认为其合法权益受到侵害时，可以向行政监察部门或者政府有关部门举报、投诉，也可以直接向人民法院起诉。
接受投诉的部门应当在七日内作出受理或者不予受理的答复。对受理的案件，应当自受理之日起三十日内作出处理决定；对不予受理的，应说明理由。
期限余量 · 「自受理之日起三十日内」
-/
def left_4028abcc61277793016127d62def152b := remaining .day 30
theorem rule_4028abcc61277793016127d62def152b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d62def152b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d62def152b .day 29, left_4028abcc61277793016127d62def152b .day 30, left_4028abcc61277793016127d62def152b .day 31, left_4028abcc61277793016127d62def152b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文
第三十一条　违反本条例第二十一条、第二十二条、第二十七条规定的，由丽江古城保护管理机构给予警告，责令改正或者恢复原状，并可以处30元以上50元以下罚款。
罚款区间 · 「30元以上50元以下罚款」
-/
def fine_4028abcc61277793016127c38e6a046f := inBand 3000 5000
theorem rule_4028abcc61277793016127c38e6a046f (fen : Nat) :
    fine_4028abcc61277793016127c38e6a046f fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (fine_4028abcc61277793016127c38e6a046f 2999, fine_4028abcc61277793016127c38e6a046f 3000, fine_4028abcc61277793016127c38e6a046f 5000, fine_4028abcc61277793016127c38e6a046f 5001) =
    (false, true, true, false) := by decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文
第三十五条　违反本条例第二十六条规定，由禄劝县、武定县人民政府承担云龙水库保护管理职责的机构和五华区、盘龙区、富民县有关行政主管部门责令改正；造成输水管道桥涵损坏的，应当限期修复或者赔偿损失；情节严重的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a13804417b2689 := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a13804417b2689 (fen : Nat) :
    fine_ff8081819ff54a6401a13804417b2689 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a13804417b2689 999999, fine_ff8081819ff54a6401a13804417b2689 1000000, fine_ff8081819ff54a6401a13804417b2689 3000000, fine_ff8081819ff54a6401a13804417b2689 3000001) =
    (false, true, true, false) := by decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文
第二十一条　擅自销售、转移、隐匿、销毁被先行登记保存的产品的，由技术监督管理部门处以被先行登记保存产品货值总金额一倍以上五倍以下的罚款，对有关责任人员处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161283a7fe979f9 := inBand 100000 500000
theorem rule_4028abcc612777930161283a7fe979f9 (fen : Nat) :
    fine_4028abcc612777930161283a7fe979f9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161283a7fe979f9 99999, fine_4028abcc612777930161283a7fe979f9 100000, fine_4028abcc612777930161283a7fe979f9 500000, fine_4028abcc612777930161283a7fe979f9 500001) =
    (false, true, true, false) := by decide

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文
第二十三条　违反本条例，有下列行为之一的人才中介组织，由当地人事行政部门给予警告、没收违法所得；情节严重的，撤销批准文件或者由市场监督管理部门依法吊销营业执照，可以并处一千元以上一万元以下罚款：
（一）擅自扩大业务范围的；
（二）提供虚假测评结果，欺骗用人单位或者流动人员的；
（三）提供、发布虚假人才信息，扰乱人才市场秩序的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808081752b7d430176b13b78ad3bae := inBand 100000 1000000
theorem rule_ff808081752b7d430176b13b78ad3bae (fen : Nat) :
    fine_ff808081752b7d430176b13b78ad3bae fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d430176b13b78ad3bae 99999, fine_ff808081752b7d430176b13b78ad3bae 100000, fine_ff808081752b7d430176b13b78ad3bae 1000000, fine_ff808081752b7d430176b13b78ad3bae 1000001) =
    (false, true, true, false) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文
第七十条　常务委员会批准的地方性法规和自治条例、单行条例，报请批准的设区的市、自治州、自治县的人民代表大会常务委员会应当在公布后的15日内将公告、法规文本、法规说明等有关备案材料送常务委员会，由常务委员会于该法规公布之日起30日内报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「15日内」
-/
def left_ff8081818d736e08018dd37223b7249b := remaining .day 15
theorem rule_ff8081818d736e08018dd37223b7249b (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018dd37223b7249b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d736e08018dd37223b7249b .day 14, left_ff8081818d736e08018dd37223b7249b .day 15, left_ff8081818d736e08018dd37223b7249b .day 16, left_ff8081818d736e08018dd37223b7249b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文
第二十七条　被监督的机关和人员认为省人大常委会有关处理的决议、决定不适当的，可以自收到决议、决定之日起30日内向省人大常委会提出申请，要求变更或者撤销，省人大常委会审议认为有关处理的决议、决定不适当的，应当予以变更或者撤销。在没有变更或者撤销以前，有关的决议、决定仍然有效。
期限余量 · 「自收到决议、决定之日起30日内」
-/
def left_4028abcc61277793016127d230c6119b := remaining .day 30
theorem rule_4028abcc61277793016127d230c6119b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d230c6119b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d230c6119b .day 29, left_4028abcc61277793016127d230c6119b .day 30, left_4028abcc61277793016127d230c6119b .day 31, left_4028abcc61277793016127d230c6119b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文
第三十七条　企业有下列情形之一的，由县级以上人民政府及其人力资源和社会保障行政部门责令改正；拒不改正的，处5000元以上2万元以下罚款；造成严重后果的，依法追究责任：
（一）非法撤销、合并工会组织的；
（二）妨碍企业工会组织职工通过职工代表大会和其他形式行使民主权利的；
（三）阻挠工会依法行使监督权的；
（四）无正当理由拒绝进行工资集体协商等平等协商签订集体合同的。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127e7b65b26e6 := inBand 500000 2000000
theorem rule_4028abcc61277793016127e7b65b26e6 (fen : Nat) :
    fine_4028abcc61277793016127e7b65b26e6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127e7b65b26e6 499999, fine_4028abcc61277793016127e7b65b26e6 500000, fine_4028abcc61277793016127e7b65b26e6 2000000, fine_4028abcc61277793016127e7b65b26e6 2000001) =
    (false, true, true, false) := by decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文
第二十七条　企业方应当自工资专项集体合同生效之日起10个工作日内，以书面形式向职工公布。
期限余量 · 「自工资专项集体合同生效之日起10个工作日内」
-/
def left_4028abcc61277793016127dd403c1c06 := remaining .workday 10
theorem rule_4028abcc61277793016127dd403c1c06 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dd403c1c06 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127dd403c1c06 .workday 9, left_4028abcc61277793016127dd403c1c06 .workday 10, left_4028abcc61277793016127dd403c1c06 .workday 11, left_4028abcc61277793016127dd403c1c06 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文
第二十六条　用人单位侵占、挪用、拖欠、虚报、冒领职工基本养老保险金的，由人力资源和社会保障行政部门负责追缴。情节严重的，可按其侵占、挪用、拖欠、虚报、冒领的资金数额处以一倍以上三倍以下的罚款。对直接责任人可处以1000元以上5000元以下罚款，并由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff808181927f12760193b882a384700a := inBand 100000 500000
theorem rule_ff808181927f12760193b882a384700a (fen : Nat) :
    fine_ff808181927f12760193b882a384700a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760193b882a384700a 99999, fine_ff808181927f12760193b882a384700a 100000, fine_ff808181927f12760193b882a384700a 500000, fine_ff808181927f12760193b882a384700a 500001) =
    (false, true, true, false) := by decide

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文
第十七条　损坏或者破坏体育设施的，应当赔偿损失，并可视情节轻重由县级以上体育行政部门对直接责任人员处以300元以上3000元以下的罚款。违反治安管理规定的，由公安机关依照治安管理规定给予处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「300元以上3000元以下的罚款」
-/
def fine_4028abcc61277793016127e92f6a2887 := inBand 30000 300000
theorem rule_4028abcc61277793016127e92f6a2887 (fen : Nat) :
    fine_4028abcc61277793016127e92f6a2887 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_4028abcc61277793016127e92f6a2887 29999, fine_4028abcc61277793016127e92f6a2887 30000, fine_4028abcc61277793016127e92f6a2887 300000, fine_4028abcc61277793016127e92f6a2887 300001) =
    (false, true, true, false) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文
第二十二条　生产经营用户破产、解散或者被吊销营业执照的，应当自宣告破产、决定解散或者被吊销营业执照之日起7日内向供电企业申请办理拆表销户手续；逾期未办理的，供电企业可以终止生产经营供电。在终止供电后，涉及生活用电的，用户应当重新办理用电手续。
期限余量 · 「自宣告破产、决定解散或者被吊销营业执照之日起7日内」
-/
def left_4028abcc612777930161282c5aee6f74 := remaining .day 7
theorem rule_4028abcc612777930161282c5aee6f74 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282c5aee6f74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161282c5aee6f74 .day 6, left_4028abcc612777930161282c5aee6f74 .day 7, left_4028abcc612777930161282c5aee6f74 .day 8, left_4028abcc612777930161282c5aee6f74 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文
第四十条　违反本条例第二十一条规定，从事电子交易服务的单位未建立投诉、受理机制，或者未对经营主体利用其网站从事的经营活动履行监督职责的，由县级以上人民政府信息化主管部门责令改正，给予警告；造成重大损失的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016128406fbd7ff0 := inBand 100000 1000000
theorem rule_4028abcc61277793016128406fbd7ff0 (fen : Nat) :
    fine_4028abcc61277793016128406fbd7ff0 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128406fbd7ff0 99999, fine_4028abcc61277793016128406fbd7ff0 100000, fine_4028abcc61277793016128406fbd7ff0 1000000, fine_4028abcc61277793016128406fbd7ff0 1000001) =
    (false, true, true, false) := by decide

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文
第二十五条　损坏或者破坏全民健身体育设施的，应当赔偿损失，并可视情节轻重，由县级以上体育行政主管部门对直接责任人员处以三百元以上三千元以下的罚款；违反治安管理规定的，由公安机关依照治安管理规定给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def fine_4028abcc61277793016127e8741527b3 := inBand 30000 300000
theorem rule_4028abcc61277793016127e8741527b3 (fen : Nat) :
    fine_4028abcc61277793016127e8741527b3 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_4028abcc61277793016127e8741527b3 29999, fine_4028abcc61277793016127e8741527b3 30000, fine_4028abcc61277793016127e8741527b3 300000, fine_4028abcc61277793016127e8741527b3 300001) =
    (false, true, true, false) := by decide

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文
第二十二条　本省行政区域内出版单位应当自正式出版物出版之日起30日内，向省公共图书馆交存不少于2册（件）正式出版物。鼓励出版单位向州（市）、县（市、区）公共图书馆交存正式出版物。
鼓励公民、法人和其他组织依法向公共图书馆捐赠符合公共图书馆收藏原则的正式出版物、编印的内部资料、手稿及其他文献信息。
接受交存、捐赠的公共图书馆应当出具交存、捐赠凭证，定期编制交存本、受赠本目录并向社会公布。
期限余量 · 「自正式出版物出版之日起30日内」
-/
def left_ff8081819fad3f6e019fb5e57cb32bcf := remaining .day 30
theorem rule_ff8081819fad3f6e019fb5e57cb32bcf (used : Nat) :
    (∃ r : Int, left_ff8081819fad3f6e019fb5e57cb32bcf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819fad3f6e019fb5e57cb32bcf .day 29, left_ff8081819fad3f6e019fb5e57cb32bcf .day 30, left_ff8081819fad3f6e019fb5e57cb32bcf .day 31, left_ff8081819fad3f6e019fb5e57cb32bcf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第三十一条　新建、改建公路建筑控制区的范围，应当自公路初步设计批准之日起30日内，由公路沿线县级以上地方人民政府依照本条例划定并公告。
新建、改建公路过程中，在公路建筑控制区内违法新建、扩建建筑物、构筑物的，当地人民政府应当组织相关部门依法及时查处。
期限余量 · 「自公路初步设计批准之日起30日内」
-/
def left_2c90e5bb64fa8313016556248cfa049e := remaining .day 30
theorem rule_2c90e5bb64fa8313016556248cfa049e (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa8313016556248cfa049e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb64fa8313016556248cfa049e .day 29, left_2c90e5bb64fa8313016556248cfa049e .day 30, left_2c90e5bb64fa8313016556248cfa049e .day 31, left_2c90e5bb64fa8313016556248cfa049e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文
第六条　对拖拉机、联合收割机和8.83千瓦以上的农业动力机械实行牌证管理。
实行牌证管理的农业机械所有者应当自取得所有权之日起30日内到所在地县级农机监理机构办理报户手续，领取号牌、行驶证、准用证后，方可使用。
期限余量 · 「自取得所有权之日起30日内」
-/
def left_4028abcc61277793016127d9addd1897 := remaining .day 30
theorem rule_4028abcc61277793016127d9addd1897 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d9addd1897 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d9addd1897 .day 29, left_4028abcc61277793016127d9addd1897 .day 30, left_4028abcc61277793016127d9addd1897 .day 31, left_4028abcc61277793016127d9addd1897 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文
第二十九条　违反本条例第二十一条规定的，由县农业机械管理部门给予警告或者责令停止营业，可以并处2000元以上10000元以下的罚款。
罚款区间 · 「2000元以上10000元以下的罚款」
-/
def fine_4028abcc61277793016127d9b153189b := inBand 200000 1000000
theorem rule_4028abcc61277793016127d9b153189b (fen : Nat) :
    fine_4028abcc61277793016127d9b153189b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127d9b153189b 199999, fine_4028abcc61277793016127d9b153189b 200000, fine_4028abcc61277793016127d9b153189b 1000000, fine_4028abcc61277793016127d9b153189b 1000001) =
    (false, true, true, false) := by decide

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文
第十九条　违反本条例第十二条规定，对农业环境造成污染和破坏的，由农业行政主管部门会同环境保护行政主管部门调查处理，责令其限期治理，承担检测、治理费用，造成损失的，赔偿损失，并可处以1000元以上30000元以下罚款。
罚款区间 · 「1000元以上30000元以下罚款」
-/
def fine_4028abcc61277793016127ddd6471c98 := inBand 100000 3000000
theorem rule_4028abcc61277793016127ddd6471c98 (fen : Nat) :
    fine_4028abcc61277793016127ddd6471c98 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127ddd6471c98 99999, fine_4028abcc61277793016127ddd6471c98 100000, fine_4028abcc61277793016127ddd6471c98 3000000, fine_4028abcc61277793016127ddd6471c98 3000001) =
    (false, true, true, false) := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文
第四十三条　违反本条例第二十八条规定，种子生产经营者未按照规定建立、保存生产经营档案的，由县级以上人民政府农业农村主管部门责令改正，处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def fine_ff8081819cf9f588019d670d3639645e := inBand 200000 2000000
theorem rule_ff8081819cf9f588019d670d3639645e (fen : Nat) :
    fine_ff8081819cf9f588019d670d3639645e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819cf9f588019d670d3639645e 199999, fine_ff8081819cf9f588019d670d3639645e 200000, fine_ff8081819cf9f588019d670d3639645e 2000000, fine_ff8081819cf9f588019d670d3639645e 2000001) =
    (false, true, true, false) := by decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文
第四十四条　违反本条例的行为，涉及村道的，由县（市、区）人民政府交通运输主管部门按照下列规定给以处罚：
（一）违反第七条第二款规定的，责令停止违法行为，没收违法所得，可以处违法所得三倍以下罚款，没有违法所得的可以处5000元以下罚款；
（二）违反第三十六条第一、二、三、五项规定的，责令停止违法行为，限期改正，逾期不改的，处100元以上300元以下罚款，情节严重的，处300元以上1000元以下罚款；违反第三十六条第四项规定的，责令停止违法行为，限期改正，逾期不改的，处200元以上500元以下罚款，情节严重的，处500元以上2000元以下罚款；
（三）违反第三十七条规定的，责令停止违法行为，限期改正，逾期不改的，处50元以上300元以下罚款；
（四）违反第三十九条规定的，责令停止违法行为，限期改正，逾期不改的，处500元以上2000元以下罚款；
（五）违反第四十一、四十二条规定的，责令停止违法行为，可以处200元以上2000元以下罚款，情节严重的，可以处2000元以上5000元以下罚款。
罚款区间 · 「100元以上300元以下罚款」
-/
def fine_4028abcc61277793016127d90e7a17f2 := inBand 10000 30000
theorem rule_4028abcc61277793016127d90e7a17f2 (fen : Nat) :
    fine_4028abcc61277793016127d90e7a17f2 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (fine_4028abcc61277793016127d90e7a17f2 9999, fine_4028abcc61277793016127d90e7a17f2 10000, fine_4028abcc61277793016127d90e7a17f2 30000, fine_4028abcc61277793016127d90e7a17f2 30001) =
    (false, true, true, false) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第十七条　未经省新闻出版行政部门批难，报纸不得变更开版、刊期，期刊不得变更开本、刊期和出版增刊。
出版单位申请变更上述事项的，省新闻出版行政部门应当自收到申请书之日起15日内作出批准或者不批准的决定，不批准的应当说明理由。
期限余量 · 「自收到申请书之日起15日内」
-/
def left_4028abcc6127779301612847a9cb06be := remaining .day 15
theorem rule_4028abcc6127779301612847a9cb06be (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612847a9cb06be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612847a9cb06be .day 14, left_4028abcc6127779301612847a9cb06be .day 15, left_4028abcc6127779301612847a9cb06be .day 16, left_4028abcc6127779301612847a9cb06be .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文
第三十三条　违反本条例第十九条、第二十一条第二款规定的，由动物防疫监督机构给予警告，责令补检，可以并处三千元以下罚款；引起动物疫情的，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127ca750c0afc := inBand 1000000 3000000
theorem rule_4028abcc61277793016127ca750c0afc (fen : Nat) :
    fine_4028abcc61277793016127ca750c0afc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127ca750c0afc 999999, fine_4028abcc61277793016127ca750c0afc 1000000, fine_4028abcc61277793016127ca750c0afc 3000000, fine_4028abcc61277793016127ca750c0afc 3000001) =
    (false, true, true, false) := by decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文
第二十六条　以招用人员或者职业培训为名欺诈劳动者的，由劳动保障部门责令改正，没收违法所得，对单位或者直接责任人处5000元以上5万元以下的罚款（其中，以职业培训欺诈劳动者情节严重的，吊销办学许可证）。造成损害的，承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612846fc8c0618 := inBand 500000 5000000
theorem rule_4028abcc6127779301612846fc8c0618 (fen : Nat) :
    fine_4028abcc6127779301612846fc8c0618 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612846fc8c0618 499999, fine_4028abcc6127779301612846fc8c0618 500000, fine_4028abcc6127779301612846fc8c0618 5000000, fine_4028abcc6127779301612846fc8c0618 5000001) =
    (false, true, true, false) := by decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文
第十七条　人力资源社会保障行政部门对违法行为的查处，应当自立案之日起六十日内结案；特殊情况，经上一级人力资源社会保障行政部门批准，可以延长，延长时间不得超过三十日。
期限余量 · 「自立案之日起六十日内」
-/
def left_ff808181927f12760193b881a1556ffc := remaining .day 60
theorem rule_ff808181927f12760193b881a1556ffc (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193b881a1556ffc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f12760193b881a1556ffc .day 59, left_ff808181927f12760193b881a1556ffc .day 60, left_ff808181927f12760193b881a1556ffc .day 61, left_ff808181927f12760193b881a1556ffc .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第十二条　州（市）、县（市、区）卫生行政部门应当自核发《设置医疗机构批准书》之日起5个工作日内，将有关材料报上一级卫生行政部门备案。
期限余量 · 「自核发《设置医疗机构批准书》之日起5个工作日内」
-/
def left_4028abcc61277793016127da645d194b := remaining .workday 5
theorem rule_4028abcc61277793016127da645d194b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127da645d194b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127da645d194b .workday 4, left_4028abcc61277793016127da645d194b .workday 5, left_4028abcc61277793016127da645d194b .workday 6, left_4028abcc61277793016127da645d194b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第十九条　历史文化名城、名镇、名村、名街保护规划按照下列程序报批：
（一）省级历史文化名城、名镇、名村、名街保护规划，由所在地人民政府逐级上报省人民政府审批；保护详细规划，由所在地规划（建设）行政主管部门逐级上报省建设行政主管部门审批；
（二）国家级历史文化名城、名镇、名村的保护规划按照国家有关规定报批。
历史文化名城、名镇、名村、名街保护规划和保护详细规划自批准之日起15日内，由组织编制规划的人民政府予以公布。
期限余量 · 「自批准之日起15日内」
-/
def left_4028abcc61277793016128470252061d := remaining .day 15
theorem rule_4028abcc61277793016128470252061d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128470252061d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128470252061d .day 14, left_4028abcc61277793016128470252061d .day 15, left_4028abcc61277793016128470252061d .day 16, left_4028abcc61277793016128470252061d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第三十四条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起5日内向选举委员会提出申诉。选举委员会对申诉意见，应在3日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的5日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「3日内」
-/
def left_ff8081817a388fca017a66920eec391d := remaining .day 3
theorem rule_ff8081817a388fca017a66920eec391d (used : Nat) :
    (∃ r : Int, left_ff8081817a388fca017a66920eec391d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817a388fca017a66920eec391d .day 2, left_ff8081817a388fca017a66920eec391d .day 3, left_ff8081817a388fca017a66920eec391d .day 4, left_ff8081817a388fca017a66920eec391d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文
第二十一条　代表收到反馈意见表后，及时填写寄送代表工作机构。代表工作机构应当自收到之日起5个工作日内将代表的反馈意见告知有关机关、组织。
代表对办理答复不满意或者有意见的，代表工作机构应当了解情况，对需要重新办理的，责成承办单位再作研究，继续办理，并在1个月内答复代表。
期限余量 · 「自收到之日起5个工作日内」
-/
def left_4028abcc61277793016127e1c0e720b2 := remaining .workday 5
theorem rule_4028abcc61277793016127e1c0e720b2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e1c0e720b2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e1c0e720b2 .workday 4, left_4028abcc61277793016127e1c0e720b2 .workday 5, left_4028abcc61277793016127e1c0e720b2 .workday 6, left_4028abcc61277793016127e1c0e720b2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文
第二十三条　违反本条例第十三条第二款、第十九条第三款规定的，由县级以上新型墙体材料行政主管部门责令限期改正，没收违法所得；逾期不改正的，按照使用数量处每立方米30元以上50元以下的罚款。
罚款区间 · 「30元以上50元以下的罚款」
-/
def fine_ff8081817cea682c017cef6a6609161b := inBand 3000 5000
theorem rule_ff8081817cea682c017cef6a6609161b (fen : Nat) :
    fine_ff8081817cea682c017cef6a6609161b fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (fine_ff8081817cea682c017cef6a6609161b 2999, fine_ff8081817cea682c017cef6a6609161b 3000, fine_ff8081817cea682c017cef6a6609161b 5000, fine_ff8081817cea682c017cef6a6609161b 5001) =
    (false, true, true, false) := by decide

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文
第二十六条　违反本条例第十七条第一款规定的，由县级以上林业草原、农业农村主管部门没收所采集、收购的古茶树种植材料或者繁殖材料，可以并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff808181844230ec018561040eb27303 := inBand 1000000 5000000
theorem rule_ff808181844230ec018561040eb27303 (fen : Nat) :
    fine_ff808181844230ec018561040eb27303 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181844230ec018561040eb27303 999999, fine_ff808181844230ec018561040eb27303 1000000, fine_ff808181844230ec018561040eb27303 5000000, fine_ff808181844230ec018561040eb27303 5000001) =
    (false, true, true, false) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十五条　《司法鉴定许可证》《司法鉴定人执业证》自发证之日起5年内有效；有效期届满需要延续的，应当在届满30日前向省司法行政部门申请。省司法行政部门应当自收到申请之日起20日内办结，并书面通知申请人。
《司法鉴定许可证》《司法鉴定人执业证》不得涂改、出借、出租、转让。
期限余量 · 「自收到申请之日起20日内」
-/
def left_ff808181927f093101938f548c4f4601 := remaining .day 20
theorem rule_ff808181927f093101938f548c4f4601 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101938f548c4f4601 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f093101938f548c4f4601 .day 19, left_ff808181927f093101938f548c4f4601 .day 20, left_ff808181927f093101938f548c4f4601 .day 21, left_ff808181927f093101938f548c4f4601 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文
第二十七条　对备案登记的规范性文件，备案审查工作机构应当进行主动审查，并自备案登记之日起5个工作日内，按照职责分工，分送相关专工委开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关专工委审查。
期限余量 · 「自备案登记之日起5个工作日内」
-/
def left_ff8081819228951601927000f9555e45 := remaining .workday 5
theorem rule_ff8081819228951601927000f9555e45 (used : Nat) :
    (∃ r : Int, left_ff8081819228951601927000f9555e45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819228951601927000f9555e45 .workday 4, left_ff8081819228951601927000f9555e45 .workday 5, left_ff8081819228951601927000f9555e45 .workday 6, left_ff8081819228951601927000f9555e45 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文
第九条　经审查符合本条例第六条规定的园艺植物新品种的品种注册申请，注册机关应当予以受理，明确申请日，给予申请号；不符合规定的，不予受理。注册机关受理或者不予受理的决定应当自收到申请文件之日起10日内通知申请人。
期限余量 · 「自收到申请文件之日起10日内」
-/
def left_ff8081817f420ac8017f8baa4b144dc9 := remaining .day 10
theorem rule_ff8081817f420ac8017f8baa4b144dc9 (used : Nat) :
    (∃ r : Int, left_ff8081817f420ac8017f8baa4b144dc9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817f420ac8017f8baa4b144dc9 .day 9, left_ff8081817f420ac8017f8baa4b144dc9 .day 10, left_ff8081817f420ac8017f8baa4b144dc9 .day 11, left_ff8081817f420ac8017f8baa4b144dc9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文
第七十九条　违反本条例第二十六条第三款规定，贮存工业固体废物未采取符合国家生态环境保护标准的防护措施的，由生态环境主管部门责令改正，处10万元以上100万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「10万元以上100万元以下的罚款」
-/
def fine_ff8081819ff54ab801a13e6c19e4402c := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a13e6c19e4402c (fen : Nat) :
    fine_ff8081819ff54ab801a13e6c19e4402c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13e6c19e4402c 9999999, fine_ff8081819ff54ab801a13e6c19e4402c 10000000, fine_ff8081819ff54ab801a13e6c19e4402c 100000000, fine_ff8081819ff54ab801a13e6c19e4402c 100000001) =
    (false, true, true, false) := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文
第三十一条　违反本条例第十九条第一款规定的，由国家公园管理机构给予警告，并处2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def fine_4028abcc61277793016127e587482496 := inBand 200000 500000
theorem rule_4028abcc61277793016127e587482496 (fen : Nat) :
    fine_4028abcc61277793016127e587482496 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc61277793016127e587482496 199999, fine_4028abcc61277793016127e587482496 200000, fine_4028abcc61277793016127e587482496 500000, fine_4028abcc61277793016127e587482496 500001) =
    (false, true, true, false) := by decide

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文
第十九条　县级以上人民政府应当组织语言文字相关部门和专家，对国家通用语言文字的使用情况实施检查。
县级以上人民政府语言文字工作部门根据实际需要，可以聘请有关人员担任国家通用语言文字监督员，对社会用语用字情况进行监督。
有关单位和个人应当支持、配合国家通用语言文字监督员的工作，对语言文字工作部门提出的整改意见应当在20日内作出答复和处理。
鼓励新闻媒体和公民对社会用语用字进行监督。
期限余量 · 「20日内」
-/
def left_4028abcc61277793016127d6b82915b0 := remaining .day 20
theorem rule_4028abcc61277793016127d6b82915b0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d6b82915b0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127d6b82915b0 .day 19, left_4028abcc61277793016127d6b82915b0 .day 20, left_4028abcc61277793016127d6b82915b0 .day 21, left_4028abcc61277793016127d6b82915b0 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第三十九条　依法完成征收土地前期工作后，县级以上人民政府方可提出征收土地申请，按照程序报有批准权的人民政府批准。
征收土地申请经依法批准后，县级以上人民政府应当自收到批准文件之日起15个工作日内在拟征收土地所在的乡（镇）和村、村民小组范围内依法发布征收土地公告，公告时间不少于10个工作日。征收土地申请经依法批准后，对个别未达成征地补偿安置协议的，由县级以上人民政府在征收土地公告期满后，依据征地补偿安置方案和补偿登记结果作出征地补偿安置决定，并依法组织实施。
期限余量 · 「自收到批准文件之日起15个工作日内」
-/
def left_ff808181927f127601939b2d93da2ce5 := remaining .workday 15
theorem rule_ff808181927f127601939b2d93da2ce5 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601939b2d93da2ce5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181927f127601939b2d93da2ce5 .workday 14, left_ff808181927f127601939b2d93da2ce5 .workday 15, left_ff808181927f127601939b2d93da2ce5 .workday 16, left_ff808181927f127601939b2d93da2ce5 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文
第五十七条　违反本条例规定，农用薄膜使用者未按照规定及时回收农用薄膜废弃物，或者农药经营者、使用者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由县级以上人民政府农业农村主管部门责令改正，处1万元以上10万元以下的罚款；使用者为个人的，可以处200元以上2000元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def fine_ff8081819ff54a6401a13808703226df := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a13808703226df (fen : Nat) :
    fine_ff8081819ff54a6401a13808703226df fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a13808703226df 999999, fine_ff8081819ff54a6401a13808703226df 1000000, fine_ff8081819ff54a6401a13808703226df 10000000, fine_ff8081819ff54a6401a13808703226df 10000001) =
    (false, true, true, false) := by decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文
第十六条　地热水资源开采井、温泉因故终止取水，有关单位、个人应当自停止使用之日起30日内，向原发证机关分别办理取水许可证、采矿许可证注销手续。
期限余量 · 「自停止使用之日起30日内」
-/
def left_4028abcc612777930161283a91207a0b := remaining .day 30
theorem rule_4028abcc612777930161283a91207a0b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283a91207a0b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161283a91207a0b .day 29, left_4028abcc612777930161283a91207a0b .day 30, left_4028abcc612777930161283a91207a0b .day 31, left_4028abcc612777930161283a91207a0b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文
第二十条　违反本条例第十五条规定，拒报或者谎报地质环境监测资料的，由县级以上有关行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f0931019292f684b9308f := inBand 100000 500000
theorem rule_ff808181927f0931019292f684b9308f (fen : Nat) :
    fine_ff808181927f0931019292f684b9308f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f0931019292f684b9308f 99999, fine_ff808181927f0931019292f684b9308f 100000, fine_ff808181927f0931019292f684b9308f 500000, fine_ff808181927f0931019292f684b9308f 500001) =
    (false, true, true, false) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第二十八条　城乡规划主管部门应当自受理建设工程规划许可申请之日起20日内，依据控制性详细规划和规划条件，对申请材料、修建性详细规划或者建设工程设计方案进行审查并作出决定。符合条件和标准的，核发建设工程规划许可证，并附具确认的建设工程设计图件；不符合条件和标准的，书面告知申请人并说明不予许可的理由。
期限余量 · 「自受理建设工程规划许可申请之日起20日内」
-/
def left_4028abcc61277793016127cc23d50c72 := remaining .day 20
theorem rule_4028abcc61277793016127cc23d50c72 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cc23d50c72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127cc23d50c72 .day 19, left_4028abcc61277793016127cc23d50c72 .day 20, left_4028abcc61277793016127cc23d50c72 .day 21, left_4028abcc61277793016127cc23d50c72 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文
第十二条　不动产登记机构应当自受理登记申请之日起三十个工作日内办结不动产登记手续，法律另有规定的除外。
期限余量 · 「自受理登记申请之日起三十个工作日内」
-/
def left_ff8081817d2837d2017d46afeb2777fd := remaining .workday 30
theorem rule_ff8081817d2837d2017d46afeb2777fd (used : Nat) :
    (∃ r : Int, left_ff8081817d2837d2017d46afeb2777fd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081817d2837d2017d46afeb2777fd .workday 29, left_ff8081817d2837d2017d46afeb2777fd .workday 30, left_ff8081817d2837d2017d46afeb2777fd .workday 31, left_ff8081817d2837d2017d46afeb2777fd .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文
第十八条　临时占用基本农田期满不归还或者不按照批准的用途使用的，由县级以上人民政府土地行政主管部门责令限期改正，并处以占用面积每平方米十五元以上三十元以下的罚款。
罚款区间 · 「十五元以上三十元以下的罚款」
-/
def fine_4028abcc612777930161284761a00676 := inBand 1500 3000
theorem rule_4028abcc612777930161284761a00676 (fen : Nat) :
    fine_4028abcc612777930161284761a00676 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 1500 :=
  offset_iff 1500 3000 fen (by decide)
example : (fine_4028abcc612777930161284761a00676 1499, fine_4028abcc612777930161284761a00676 1500, fine_4028abcc612777930161284761a00676 3000, fine_4028abcc612777930161284761a00676 3001) =
    (false, true, true, false) := by decide

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文
第二十三条　县级以上人民政府工商、税务、质量技术监督等行政执法部门，对外来投资企业提出的有关执法和服务方面的问题应当按规定时限办理；没有规定时限的，应当在15日内将办理情况告知外来投资企业。
期限余量 · 「15日内」
-/
def left_4028abcc61277793016127eb60472afc := remaining .day 15
theorem rule_4028abcc61277793016127eb60472afc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eb60472afc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127eb60472afc .day 14, left_4028abcc61277793016127eb60472afc .day 15, left_4028abcc61277793016127eb60472afc .day 16, left_4028abcc61277793016127eb60472afc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文
第四十七条　违反本条例第三十五条第二款规定的，由县级以上人民政府确定的监督管理部门责令改正，并可以处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13806c4530999 := inBand 50000 200000
theorem rule_ff808181a0bc9b0a01a13806c4530999 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13806c4530999 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13806c4530999 49999, fine_ff808181a0bc9b0a01a13806c4530999 50000, fine_ff808181a0bc9b0a01a13806c4530999 200000, fine_ff808181a0bc9b0a01a13806c4530999 200001) =
    (false, true, true, false) := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第十七条　用人单位应当及时为失业人员出具终止或者解除劳动、人事关系的证明，告知其按照规定享有失业保险待遇的权利，并将失业人员的名单等资料自终止或者解除劳动、人事关系之日起15日内，报所在地的县（市、区）失业保险机构备案。
期限余量 · 「自终止或者解除劳动、人事关系之日起15日内」
-/
def left_ff80808175265dd40176b15150292eab := remaining .day 15
theorem rule_ff80808175265dd40176b15150292eab (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b15150292eab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176b15150292eab .day 14, left_ff80808175265dd40176b15150292eab .day 15, left_ff80808175265dd40176b15150292eab .day 16, left_ff80808175265dd40176b15150292eab .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第十八条　学前教育机构变更登记事项或者终止的，应当报审批、登记机关申请办理变更或者注销手续。审批、登记机关应当自受理申请之日起20日内办理完毕，并将有关情况向社会公开。
学前教育机构终止的，举办者应当妥善安置在园儿童，并依法进行财务清算。
期限余量 · 「自受理申请之日起20日内」
-/
def left_4028abcc61277793016127efebeb2fbc := remaining .day 20
theorem rule_4028abcc61277793016127efebeb2fbc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127efebeb2fbc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127efebeb2fbc .day 19, left_4028abcc61277793016127efebeb2fbc .day 20, left_4028abcc61277793016127efebeb2fbc .day 21, left_4028abcc61277793016127efebeb2fbc .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第五十九条　生产经营单位的安全生产管理人员未履行本条例第十八条第一款规定职责的，责令限期改正，处1万元以上3万元以下的罚款；导致发生生产安全事故的，暂停或者吊销其与安全生产有关的资格，并处上一年年收入20%以上50%以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_ff8081819ff54ab801a12ded273151b4 := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a12ded273151b4 (fen : Nat) :
    fine_ff8081819ff54ab801a12ded273151b4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a12ded273151b4 999999, fine_ff8081819ff54ab801a12ded273151b4 1000000, fine_ff8081819ff54ab801a12ded273151b4 3000000, fine_ff8081819ff54ab801a12ded273151b4 3000001) =
    (false, true, true, false) := by decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文
第四十三条　违反本条例第十九条第一款规定，在宗教活动场所外利用投影、灯光或者其他手段营造具有大型露天宗教造像效果的图像、影像的，由县级人民政府宗教事务部门责令改正；拒不改正的，处1000元以上1万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff8081817d556746017d7933523823bc := inBand 100000 1000000
theorem rule_ff8081817d556746017d7933523823bc (fen : Nat) :
    fine_ff8081817d556746017d7933523823bc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817d556746017d7933523823bc 99999, fine_ff8081817d556746017d7933523823bc 100000, fine_ff8081817d556746017d7933523823bc 1000000, fine_ff8081817d556746017d7933523823bc 1000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文
第十二条　新建民用建筑的防空地下室设计方案由项目所在州（市）人民政府人民防空主管部门和建设行政主管部门审批；人民防空主管部门和建设行政主管部门应当自收到设计方案之日起20日内出具审批意见。
未经人民防空主管部门和建设行政主管部门审查批准防空地下室设计方案的项目，规划部门不得发给规划许可证，建设部门不得发给施工许可证。违反前述规定发放许可证的，应当收回所发许可证，并重新审查补办手续。
期限余量 · 「自收到设计方案之日起20日内」
-/
def left_4028abcc612777930161285292031240 := remaining .day 20
theorem rule_4028abcc612777930161285292031240 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285292031240 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161285292031240 .day 19, left_4028abcc612777930161285292031240 .day 20, left_4028abcc612777930161285292031240 .day 21, left_4028abcc612777930161285292031240 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第五十六条　违反本办法第三十六条规定的，由主管部门给予警告，可以并处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff808181987f0d79019897eb1ea00522 := inBand 2000000 10000000
theorem rule_ff808181987f0d79019897eb1ea00522 (fen : Nat) :
    fine_ff808181987f0d79019897eb1ea00522 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181987f0d79019897eb1ea00522 1999999, fine_ff808181987f0d79019897eb1ea00522 2000000, fine_ff808181987f0d79019897eb1ea00522 10000000, fine_ff808181987f0d79019897eb1ea00522 10000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文
第十七条　有关委员会在常务委员会会议结束后5个工作日内全面、准确汇总整理常务委员会组成人员的审议意见，由常务委员会办事机构交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。
期限余量 · 「5个工作日内」
-/
def left_ff8081819ad9400b019adcd1f15a1845 := remaining .workday 5
theorem rule_ff8081819ad9400b019adcd1f15a1845 (used : Nat) :
    (∃ r : Int, left_ff8081819ad9400b019adcd1f15a1845 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ad9400b019adcd1f15a1845 .workday 4, left_ff8081819ad9400b019adcd1f15a1845 .workday 5, left_ff8081819ad9400b019adcd1f15a1845 .workday 6, left_ff8081819ad9400b019adcd1f15a1845 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文
第四十七条　各级妇女联合会对权益受到侵害的妇女的投诉，应当依法维护其权益，并有权向有关部门或者单位发出监督建议书；对需要进行诉讼的，应当给予帮助。
各级妇女儿童工作委员会对严重侵害妇女权益的行为和造成严重社会影响的侵害妇女权益事件，有关部门履行职责不力的，可以向其发出督促执行书。有关部门应当自接到督促执行书之日起30日内依法处理并作出答复，逾期不作出答复也不处理的，妇女儿童工作委员会可以责令其改正，并建议上级机关或者主管部门对直接负责的领导和其他责任人员给予行政处分。
期限余量 · 「自接到督促执行书之日起30日内」
-/
def left_4028abcc612777930161284243d201c7 := remaining .day 30
theorem rule_4028abcc612777930161284243d201c7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284243d201c7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284243d201c7 .day 29, left_4028abcc612777930161284243d201c7 .day 30, left_4028abcc612777930161284243d201c7 .day 31, left_4028abcc612777930161284243d201c7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文
第十一条　工会主席、副主席任期未满时，不得随意调动其工作。确需调动工作、变更工作岗位或者解除劳动合同的，应当事先征得本级工会委员会和上一级工会同意。上一级工会接到书面征求意见后，应当在15日内作出书面答复，逾期不答复的视为同意。
期限余量 · 「15日内」
-/
def left_ff80818188d322d501891eab954d230a := remaining .day 15
theorem rule_ff80818188d322d501891eab954d230a (used : Nat) :
    (∃ r : Int, left_ff80818188d322d501891eab954d230a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188d322d501891eab954d230a .day 14, left_ff80818188d322d501891eab954d230a .day 15, left_ff80818188d322d501891eab954d230a .day 16, left_ff80818188d322d501891eab954d230a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文
第二十三条　归侨、侨眷依照国家规定申请出境时，公安机关应当依法审批并正式通知申请人。申请人认为不批准其出境不符合有关法律、法规规定的，有权向上一级公安机关提出申诉，受理机关应当自收到申诉之日起三十日内作出处理和答复。
期限余量 · 「自收到申诉之日起三十日内」
-/
def left_ff808181844232f701856223ffcc466b := remaining .day 30
theorem rule_ff808181844232f701856223ffcc466b (used : Nat) :
    (∃ r : Int, left_ff808181844232f701856223ffcc466b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844232f701856223ffcc466b .day 29, left_ff808181844232f701856223ffcc466b .day 30, left_ff808181844232f701856223ffcc466b .day 31, left_ff808181844232f701856223ffcc466b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文
第四十六条　违反本办法第二十一条规定的，由市场监管、文化和旅游、公安等部门按照职责分工责令限期改正，给予警告；拒不改正或者造成严重后果的，责令停业整顿或者吊销相关许可证，并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff80818182257d32018262cd31143366 := inBand 1000000 10000000
theorem rule_ff80818182257d32018262cd31143366 (fen : Nat) :
    fine_ff80818182257d32018262cd31143366 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818182257d32018262cd31143366 999999, fine_ff80818182257d32018262cd31143366 1000000, fine_ff80818182257d32018262cd31143366 10000000, fine_ff80818182257d32018262cd31143366 10000001) =
    (false, true, true, false) := by decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文
第二十九条　村民委员会实行村务公开制度，接受村民监督。村务公开的主要内容:
（一）本办法第十九条、第二十三条规定的由村民会议、村民代表会议讨论决定的事项及其实施情况；
（二）村集体债权债务情况；
（三）公共基建项目的投资方案和资金使用情况；
（四）国家扶助、补贴款物和捐赠款物的发放、使用情况；
（五）国家计划生育政策的落实方案；
（六）享受政府或者社会救助的人员名单；
（七）水电费收缴情况；
（八）协助人民政府开展工作情况、年度计划执行情况；
（九）涉及本村村民利益，村民普遍关心的其他事项。
前款规定事项中，一般事项或者村务管理活动中相对固定的事项至少每季度公布1次；集体财务往来较多的，收支情况应当每月公布1次；涉及村民利益并需行政机关批准的事项，应当自收到批复后5日内公布；村办集体经济项目、公益事业项目和时限较长的事项，应当及时公布决策、进展和完成情况。
期限余量 · 「5日内」
-/
def left_ff80808175265dd40176b1a335183129 := remaining .day 5
theorem rule_ff80808175265dd40176b1a335183129 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b1a335183129 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808175265dd40176b1a335183129 .day 4, left_ff80808175265dd40176b1a335183129 .day 5, left_ff80808175265dd40176b1a335183129 .day 6, left_ff80808175265dd40176b1a335183129 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文
第三十六条　违反本办法第十条规定，未经县级以上人民政府水行政主管部门审查同意，擅自在江河或者湖泊上新建、改建、扩建水工程的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处1万元以上10万元以下的罚款。
罚款区间 · 「1万元以上10万元以下的罚款」
-/
def fine_ff8081819ff54a6401a1380051f5264a := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a1380051f5264a (fen : Nat) :
    fine_ff8081819ff54a6401a1380051f5264a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a1380051f5264a 999999, fine_ff8081819ff54a6401a1380051f5264a 1000000, fine_ff8081819ff54a6401a1380051f5264a 10000000, fine_ff8081819ff54a6401a1380051f5264a 10000001) =
    (false, true, true, false) := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文
第三十三条　违反本条例第十条、第十八条的规定，不按照许可证的许可范围生产或者使用实验动物及相关产品的，由省科学技术行政主管部门责令停止生产、使用，限期改正，没收违法所得；情节严重的，吊销其许可证并予以公告。
未取得许可证，擅自从事实验动物生产、使用等活动的，由省科学技术行政主管部门予以通报，责令停止违法活动；没收违法所得，并处2000元以上2万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def fine_ff808181927f12760192940b6a7d3a87 := inBand 200000 2000000
theorem rule_ff808181927f12760192940b6a7d3a87 (fen : Nat) :
    fine_ff808181927f12760192940b6a7d3a87 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181927f12760192940b6a7d3a87 199999, fine_ff808181927f12760192940b6a7d3a87 200000, fine_ff808181927f12760192940b6a7d3a87 2000000, fine_ff808181927f12760192940b6a7d3a87 2000001) =
    (false, true, true, false) := by decide

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文
第二十一条　使用少数民族语言文字的单位或者个人提出审定申请时，应当提供国家通用语言文字和少数民族语言文字相对照的书面申请材料和样式。县级以上民族事务主管部门应当自收到申请书和有关材料之日起20日内审定，审定前交少数民族语言文字工作机构进行规范性审核。经审定同意的，发给批准文件；不同意的，应当书面说明理由。
期限余量 · 「自收到申请书和有关材料之日起20日内」
-/
def left_4028abcc61277793016127d69bf61592 := remaining .day 20
theorem rule_4028abcc61277793016127d69bf61592 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d69bf61592 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127d69bf61592 .day 19, left_4028abcc61277793016127d69bf61592 .day 20, left_4028abcc61277793016127d69bf61592 .day 21, left_4028abcc61277793016127d69bf61592 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文
第二十一条　用人单位接到《工会劳动法律监督意见书》后，应当在20日内向发出意见书的工会作出书面答复，说明情况和改正措施。用人单位认为工会意见不适当的，应当在答复中说明理由。
期限余量 · 「20日内」
-/
def left_4028abcc61277793016127dc9fc81b69 := remaining .day 20
theorem rule_4028abcc61277793016127dc9fc81b69 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc9fc81b69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127dc9fc81b69 .day 19, left_4028abcc61277793016127dc9fc81b69 .day 20, left_4028abcc61277793016127dc9fc81b69 .day 21, left_4028abcc61277793016127dc9fc81b69 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文
第三十一条　违反本条例第十九条规定，擅自接收、转播境外卫星电视节目的，由县级以上人民政府广播电视行政主管部门责令改正，并处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff808081752b7d430176b144b3753bf3 := inBand 1000000 2000000
theorem rule_ff808081752b7d430176b144b3753bf3 (fen : Nat) :
    fine_ff808081752b7d430176b144b3753bf3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808081752b7d430176b144b3753bf3 999999, fine_ff808081752b7d430176b144b3753bf3 1000000, fine_ff808081752b7d430176b144b3753bf3 2000000, fine_ff808081752b7d430176b144b3753bf3 2000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文
第二十八条　对建设工程初步设计审查的申请，审批部门应当自收到建设工程初步设计申请之日起5个工作日内决定是否受理。材料齐全、符合法定形式的，应予受理；材料不齐全或者不符合法定形式的，应当当场或者自收到申请之日起5个工作日内一次性告知申请人需补正的全部材料，逾期不告知的，自收到材料之日起即为受理。
有关审批部门应当自决定受理申请之日起20日内完成审查工作。符合条件的，予以批准；不符合条件的，应当作出不予批准的书面决定，并说明理由。
期限余量 · 「自决定受理申请之日起20日内」
-/
def left_ff808181927f09310193b88631f54656 := remaining .day 20
theorem rule_ff808181927f09310193b88631f54656 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193b88631f54656 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f09310193b88631f54656 .day 19, left_ff808181927f09310193b88631f54656 .day 20, left_ff808181927f09310193b88631f54656 .day 21, left_ff808181927f09310193b88631f54656 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第二十三条　建设行政主管部门应当自接到建筑工程抗震设防专项审查报告之日起20个工作日内组织审查，提出书面审查意见，并将审查结果告知建设单位。
经审查不合格的建筑工程设计，由设计单位重新设计并报审。
对审查结论有争议的，设计单位或者建设单位可以申请上一级建设行政主管部门组织复审。
期限余量 · 「自接到建筑工程抗震设防专项审查报告之日起20个工作日内」
-/
def left_ff808181927f093101929406da6f3587 := remaining .workday 20
theorem rule_ff808181927f093101929406da6f3587 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101929406da6f3587 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181927f093101929406da6f3587 .workday 19, left_ff808181927f093101929406da6f3587 .workday 20, left_ff808181927f093101929406da6f3587 .workday 21, left_ff808181927f093101929406da6f3587 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文
第十九条　评标由招标单位邀请有关主管部门和有关单位的领导、专家、工程技术人员组成的评标委员会或者评标小组负责。评标必须严格按照招标投标条件进行综合评议，择优提出推荐意见。建设单位根据评标委员会或者评标小组的推荐意见确定中标单位。
中标单位确定后，由建设单位发出经招标投标管理机构签证的中标通知书。
自中标通知书发出之日起，中标单位与建设单位应当在三十日内根据招标文件及投标文件签订工程承发包合同。
招标投标工作中发生的费用，由建设单位和中标单位支付。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b0193b884453973bd := remaining .day 30
theorem rule_ff808181927f0e7b0193b884453973bd (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193b884453973bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193b884453973bd .day 29, left_ff808181927f0e7b0193b884453973bd .day 30, left_ff808181927f0e7b0193b884453973bd .day 31, left_ff808181927f0e7b0193b884453973bd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文
第四十一条　建设工程质量检测试验单位伪造检测数据、检验结论的，由县以上建设行政主管部门责令改正，没收全部检测费用，可并处检测费用十倍的罚款，情节严重的，对直接责任人员处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128460f9e0542 := inBand 1000000 3000000
theorem rule_4028abcc61277793016128460f9e0542 (fen : Nat) :
    fine_4028abcc61277793016128460f9e0542 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128460f9e0542 999999, fine_4028abcc61277793016128460f9e0542 1000000, fine_4028abcc61277793016128460f9e0542 3000000, fine_4028abcc61277793016128460f9e0542 3000001) =
    (false, true, true, false) := by decide

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文
第十三条　建设工程合同价应当根据招标文件和中标人的投标文件确定。
建设工程合同应当自签订之日起三十日内，连同招投标文件一并送建设行政主管部门登记备案。
期限余量 · 「自签订之日起三十日内」
-/
def left_4028abcc6127779301612848105a0721 := remaining .day 30
theorem rule_4028abcc6127779301612848105a0721 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612848105a0721 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612848105a0721 .day 29, left_4028abcc6127779301612848105a0721 .day 30, left_4028abcc6127779301612848105a0721 .day 31, left_4028abcc6127779301612848105a0721 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文
第三十九条　机关、团体、企业事业单位及其他组织违反本条例有下列行为之一的，由县级人民政府给予通报批评，责令改正，并可以处3000元以上3万元以下罚款；对单位直接负责的主管人员和其他直接责任人员，依法给予行政处分或者纪律处分：
（一）拒绝完成征兵任务的；
（二）不按规定组织适龄公民进行兵役登记的；
（三）阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
（四）隐瞒适龄公民人数的；
（五）弄虚作假或者采用其他手段庇护应征公民逃避服兵役或者使不合格兵员进入部队的；
（六）不按规定接收部队退回的新兵的。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def fine_4028abcc6127779301612844562b03c5 := inBand 300000 3000000
theorem rule_4028abcc6127779301612844562b03c5 (fen : Nat) :
    fine_4028abcc6127779301612844562b03c5 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612844562b03c5 299999, fine_4028abcc6127779301612844562b03c5 300000, fine_4028abcc6127779301612844562b03c5 3000000, fine_4028abcc6127779301612844562b03c5 3000001) =
    (false, true, true, false) := by decide

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文
第十三条　慈善组织开展公开募捐，应当依法取得公开募捐资格，并按照慈善法和国家有关规定制定募捐方案，通过国家统一的慈善信息平台向其登记的民政部门备案。
慈善组织对每项募捐方案应当单独备案，并在备案后根据募捐方案开展活动。在公开募捐活动进行中，募捐方案的有关事项发生变化的，应当向原备案的民政部门补正并说明理由，并将相关接收和使用情况依法进行公开。
慈善组织为了应对重大突发事件，无法在开展公开募捐活动前办理募捐方案备案的，应当在公开募捐活动开始后10日内补办备案手续。
具有公开募捐资格的慈善组织放弃公开募捐资格的，应当向办理其登记的民政部门申请注销公开募捐资格。慈善组织被注销公开募捐资格后，负责登记的民政部门应当收回公开募捐资格证书，并及时向社会公告。
期限余量 · 「10日内」
-/
def left_ff8081819ff541ea01a01d2d7a3636a9 := remaining .day 10
theorem rule_ff8081819ff541ea01a01d2d7a3636a9 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a01d2d7a3636a9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a01d2d7a3636a9 .day 9, left_ff8081819ff541ea01a01d2d7a3636a9 .day 10, left_ff8081819ff541ea01a01d2d7a3636a9 .day 11, left_ff8081819ff541ea01a01d2d7a3636a9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文
第四十条　违反本条例第二十四条规定，水工程所有者、经营管理者不服从有管辖权的人民政府防汛抗旱指挥机构对水量统一调度的，由县级以上人民政府水行政主管部门责令改正，予以警告，限期采取补救措施；拒不改正，造成严重后果的，处3000元以上3万元以下罚款；违反治安管理规定的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def fine_4028abcc61277793016127d93ff41824 := inBand 300000 3000000
theorem rule_4028abcc61277793016127d93ff41824 (fen : Nat) :
    fine_4028abcc61277793016127d93ff41824 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127d93ff41824 299999, fine_4028abcc61277793016127d93ff41824 300000, fine_4028abcc61277793016127d93ff41824 3000000, fine_4028abcc61277793016127d93ff41824 3000001) =
    (false, true, true, false) := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第六十七条　违反本条例规定，在生态保护核心区新建、扩建、擅自改建建筑物、构筑物或者设施的，由当地县级以上人民政府责令停止建设，限期拆除，可以处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff808181a0bc9b0a01a1380dc5450a11 := inBand 5000000 10000000
theorem rule_ff808181a0bc9b0a01a1380dc5450a11 (fen : Nat) :
    fine_ff808181a0bc9b0a01a1380dc5450a11 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a1380dc5450a11 4999999, fine_ff808181a0bc9b0a01a1380dc5450a11 5000000, fine_ff808181a0bc9b0a01a1380dc5450a11 10000000, fine_ff808181a0bc9b0a01a1380dc5450a11 10000001) =
    (false, true, true, false) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文
第三十五条　招标人和中标人应当自中标通知书发出之日起30日内，按照招标文件和中标人投标文件的约定订立书面合同。招标人和投标人不得再订立背离合同实质性内容的其他协议。招标人应当按照合同约定，严格履行资金拨付的义务。
期限余量 · 「自中标通知书发出之日起30日内」
-/
def left_4028abcc61277793016127da31ae1918 := remaining .day 30
theorem rule_4028abcc61277793016127da31ae1918 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127da31ae1918 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127da31ae1918 .day 29, left_4028abcc61277793016127da31ae1918 .day 30, left_4028abcc61277793016127da31ae1918 .day 31, left_4028abcc61277793016127da31ae1918 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文
第五十四条　违反本条例第二十九条第二款规定的，由旅游行政主管部门责令改正；拒不改正的，处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181927f0931019294044d8b3567 := inBand 50000 200000
theorem rule_ff808181927f0931019294044d8b3567 (fen : Nat) :
    fine_ff808181927f0931019294044d8b3567 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f0931019294044d8b3567 49999, fine_ff808181927f0931019294044d8b3567 50000, fine_ff808181927f0931019294044d8b3567 200000, fine_ff808181927f0931019294044d8b3567 200001) =
    (false, true, true, false) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文
第三十九条　违反本条例第二十条规定的，由无线电管理机构封存或者没收设备，可以并处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc6127779301612849db9b08c8 := inBand 100000 1000000
theorem rule_4028abcc6127779301612849db9b08c8 (fen : Nat) :
    fine_4028abcc6127779301612849db9b08c8 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612849db9b08c8 99999, fine_4028abcc6127779301612849db9b08c8 100000, fine_4028abcc6127779301612849db9b08c8 1000000, fine_4028abcc6127779301612849db9b08c8 1000001) =
    (false, true, true, false) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文
第三十二条　无线电管理机构依法行使监督检查权，被检查的单位和个人应当予以配合，不得拒绝、阻挠。
无线电管理机构对涉嫌违法行为的查处，应当自立案之日起六十日内办结；对依法查封或者扣押的无线电发射设备应当妥善保存，并自查封、扣押之日起三十日内做出处理决定。有特殊情况需要延长的，经同级无线电管理机构负责人批准后可以延长，延长时间不得超过三十日。
期限余量 · 「自查封、扣押之日起三十日内」
-/
def left_4028abcc6127779301612849a1ec0894 := remaining .day 30
theorem rule_4028abcc6127779301612849a1ec0894 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612849a1ec0894 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612849a1ec0894 .day 29, left_4028abcc6127779301612849a1ec0894 .day 30, left_4028abcc6127779301612849a1ec0894 .day 31, left_4028abcc6127779301612849a1ec0894 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文
第六十八条　违反本条例规定，在生态保护核心区、生态保护缓冲区有下列行为之一的，由江川区人民政府湖泊管理机构或者有关主管部门予以处罚：
（一）新建排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处2万元以上10万元以下罚款；情节严重的，处10万元以上50万元以下罚款，责令限制生产、停产整治；
（二）畜禽规模养殖的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报县级以上人民政府责令拆除或者关闭；
（三）损毁或者擅自移动界桩、星云湖保护相关标识标牌、环卫设施的，由江川区人民政府湖泊管理机构责令改正，处1000元以上2000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13458bb4f78b4 := inBand 100000 200000
theorem rule_ff808181a0bc9b0a01a13458bb4f78b4 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13458bb4f78b4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13458bb4f78b4 99999, fine_ff808181a0bc9b0a01a13458bb4f78b4 100000, fine_ff808181a0bc9b0a01a13458bb4f78b4 200000, fine_ff808181a0bc9b0a01a13458bb4f78b4 200001) =
    (false, true, true, false) := by decide

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文
第二十条　违反第十四条规定的，由有关行政主管部门责令停止违法行为，限期整改。对其中违反第五项、第六项规定的，可对单位处2000元以上5万元以下的罚款，对个人处1000元以下的罚款；违反第七项规定的，责令补种毁坏株数、面积1至3倍的树木、草地，可处毁坏林木、草地价值1倍至5倍的罚款；违反第八项规定的，可按照非法开垦种植的陡坡地面积处以每平方米1至2元的罚款。
罚款区间 · 「2000元以上5万元以下的罚款」
-/
def fine_ff8081819ff54ab801a13454a8ba7f22 := inBand 200000 5000000
theorem rule_ff8081819ff54ab801a13454a8ba7f22 (fen : Nat) :
    fine_ff8081819ff54ab801a13454a8ba7f22 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13454a8ba7f22 199999, fine_ff8081819ff54ab801a13454a8ba7f22 200000, fine_ff8081819ff54ab801a13454a8ba7f22 5000000, fine_ff8081819ff54ab801a13454a8ba7f22 5000001) =
    (false, true, true, false) := by decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文
第五十七条　违反本条例下列规定的，由区公安机关予以处罚：
（一）违反本条例第三十一条规定的，予以警告，可以并处150元以上200元以下罚款；
（二）违反第四十一条第二项、第三项规定的，责令改正，可以处200元以上500元以下罚款。
罚款区间 · 「150元以上200元以下罚款」
-/
def fine_4028abcc61277793016127d314ea1250 := inBand 15000 20000
theorem rule_4028abcc61277793016127d314ea1250 (fen : Nat) :
    fine_4028abcc61277793016127d314ea1250 fen = true ↔ 15000 ≤ fen ∧ fen - 15000 ≤ 5000 :=
  offset_iff 15000 20000 fen (by decide)
example : (fine_4028abcc61277793016127d314ea1250 14999, fine_4028abcc61277793016127d314ea1250 15000, fine_4028abcc61277793016127d314ea1250 20000, fine_4028abcc61277793016127d314ea1250 20001) =
    (false, true, true, false) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文
第五十五条　违反本条例下列规定的，由有关部门予以处罚：
（一）违反第十八条第二款规定的，由卫生行政主管部门责令改正，处1000元以上5000元以下的罚款；
（二）违反第十九条第二款规定的，由水行政主管部门责令停止违法行为，采取补救措施，可以处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任；
（三）违反第三十二条规定的，由农业行政主管部门责令改正，没收违法所得，对个人处100元以上500元以下的罚款，对单位处1万元以上5万元以下的罚款；
（四）违反第四十条第一款规定的，由环保行政主管部门责令停止违法行为，对个人处500元以上2000元以下的罚款，对单位处5000元以上2万元以下的罚款；违反第二款规定的，责令停止违法行为，限期改正；逾期不改正的，处1万元以上5万元以下的罚款；
（五）违反第四十一条第一款第一项、第二项、第四项规定的，由环保行政主管部门责令改正，可以处5000元以上2万元以下的罚款；违反第一款第三项规定的，责令改正，可以处1000元以上5000元以下的罚款；
（六）违反第四十四条第一款规定，未经批准施划停车泊位的，由公安机关交通管理部门予以警告，没收违法所得，对个人处500元以上2000元以下的罚款，对单位处1万元以上3万元以下的罚款；
（七）违反第四十五条、第四十六条规定的，由公安机关交通管理部门予以警告，可以处50元以上200元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def fine_4028abcc612777930161283ec6037e41 := inBand 10000 50000
theorem rule_4028abcc612777930161283ec6037e41 (fen : Nat) :
    fine_4028abcc612777930161283ec6037e41 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161283ec6037e41 9999, fine_4028abcc612777930161283ec6037e41 10000, fine_4028abcc612777930161283ec6037e41 50000, fine_4028abcc612777930161283ec6037e41 50001) =
    (false, true, true, false) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文
第十四条　村民选举委员会应当在选举日20日前将参加选举的选民名单张榜公布。
村民对公布的选民名单有异议的，应当自名单公布之日起5日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起3日内作出处理决定，并公布处理结果。
村民选举委员会应当在选举日3日前发放选民证。
期限余量 · 「自名单公布之日起5日内」
-/
def left_ff80808175265dd40176b12c889e2d8e := remaining .day 5
theorem rule_ff80808175265dd40176b12c889e2d8e (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b12c889e2d8e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808175265dd40176b12c889e2d8e .day 4, left_ff80808175265dd40176b12c889e2d8e .day 5, left_ff80808175265dd40176b12c889e2d8e .day 6, left_ff80808175265dd40176b12c889e2d8e .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文
第六十七条　违反本条例规定，在生态保护核心区、生态保护缓冲区有下列行为之一的，由通海县人民政府湖泊管理机构或者有关部门予以处罚：
（一）新建、改建、扩建工业项目、商品住宅的，由自然资源、生态环境、住房城乡建设等主管部门依法查处；
（二）新增除城镇污水集中处理设施排污口外的排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处2万元以上10万元以下罚款；情节严重的，处10万元以上50万元以下罚款，责令限制生产、停产整治；
（三）建设高污染、高耗水、高耗能项目的，由生态环境等主管部门依法查处；
（四）规模化畜禽养殖和屠宰的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13457a065787d := inBand 10000000 50000000
theorem rule_ff808181a0bc9b0a01a13457a065787d (fen : Nat) :
    fine_ff808181a0bc9b0a01a13457a065787d fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13457a065787d 9999999, fine_ff808181a0bc9b0a01a13457a065787d 10000000, fine_ff808181a0bc9b0a01a13457a065787d 50000000, fine_ff808181a0bc9b0a01a13457a065787d 50000001) =
    (false, true, true, false) := by decide

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文
第十四条　县级以上人民政府林业主管部门对受理的登记申请，应当自受理之日起10个工作日内，在林地所在地的村民委员会、村民小组范围内进行公示，公示期为40日。
期限余量 · 「自受理之日起10个工作日内」
-/
def left_4028abcc61277793016127c610a506df := remaining .workday 10
theorem rule_4028abcc61277793016127c610a506df (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c610a506df .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127c610a506df .workday 9, left_4028abcc61277793016127c610a506df .workday 10, left_4028abcc61277793016127c610a506df .workday 11, left_4028abcc61277793016127c610a506df .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文
第三十七条　违反本条例规定，销售无质量检验证书林木种子的，由县级以上人民政府林业主管部门责令改正，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127c6151206e4 := inBand 200000 1000000
theorem rule_4028abcc61277793016127c6151206e4 (fen : Nat) :
    fine_4028abcc61277793016127c6151206e4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c6151206e4 199999, fine_4028abcc61277793016127c6151206e4 200000, fine_4028abcc61277793016127c6151206e4 1000000, fine_4028abcc61277793016127c6151206e4 1000001) =
    (false, true, true, false) := by decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文
第十一条　经现场检查确认用户窃电的，供电企业应当予以制止，向其发出《制止窃电通知书》，并可以中止供电；同时应当报请电力行政管理部门依法处理。但是中止供电会导致用户生产设备造成重大损害或者给社会公共利益造成损害的除外。在对窃电者中止供电时，不得影响其他用户正常用电。
窃电者按所窃电量补交电费并承担违约责任后，供电企业即应当恢复供电。
用户对中止供电有异议的，可以自被中止供电之日起15日内向电力行政管理部门投诉；电力行政管理部门应当自接到投诉之日起7日内依法处理。
期限余量 · 「自接到投诉之日起7日内」
-/
def left_4028abcc61277793016127ce53ec0e4c := remaining .day 7
theorem rule_4028abcc61277793016127ce53ec0e4c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ce53ec0e4c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127ce53ec0e4c .day 6, left_4028abcc61277793016127ce53ec0e4c .day 7, left_4028abcc61277793016127ce53ec0e4c .day 8, left_4028abcc61277793016127ce53ec0e4c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文
第四十二条　违反本条例第三十条规定的，由县级以上林业行政主管部门责令停止违法行为，没收非法收购、储运、中转的木材，有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下罚款；没有违法所得的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181927f09310192b346f93e0c19 := inBand 50000 500000
theorem rule_ff808181927f09310192b346f93e0c19 (fen : Nat) :
    fine_ff808181927f09310192b346f93e0c19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181927f09310192b346f93e0c19 49999, fine_ff808181927f09310192b346f93e0c19 50000, fine_ff808181927f09310192b346f93e0c19 500000, fine_ff808181927f09310192b346f93e0c19 500001) =
    (false, true, true, false) := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文
第四十八条　违反本条例规定，破坏和侵占森林防火通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带、设施设备的，由县级以上人民政府林业行政主管部门责令停止违法行为，赔偿损失，对个人可以处500元以上2000元以下罚款，对单位并处1万元以上2万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127cadc3f0b44 := inBand 1000000 2000000
theorem rule_4028abcc61277793016127cadc3f0b44 (fen : Nat) :
    fine_4028abcc61277793016127cadc3f0b44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127cadc3f0b44 999999, fine_4028abcc61277793016127cadc3f0b44 1000000, fine_4028abcc61277793016127cadc3f0b44 2000000, fine_4028abcc61277793016127cadc3f0b44 2000001) =
    (false, true, true, false) := by decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文
第三十一条　违反本条例第二十三条规定的，由县级人民政府工商行政管理部门没收制作设备和棺材，可以并处200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def fine_4028abcc612777930161288efaca4547 := inBand 20000 100000
theorem rule_4028abcc612777930161288efaca4547 (fen : Nat) :
    fine_4028abcc612777930161288efaca4547 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161288efaca4547 19999, fine_4028abcc612777930161288efaca4547 20000, fine_4028abcc612777930161288efaca4547 100000, fine_4028abcc612777930161288efaca4547 100001) =
    (false, true, true, false) := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文
第三十一条　从事母婴保健和医学技术鉴定的人员，违反本条例规定，出具虚假的婚前医学检查证明、新生儿出生医学证明和母婴保健医学技术鉴定证明，所出具的医学证明无效，由医疗保健机构或卫生健康行政主管部门根据情况给予处分；情节严重的，依法取消执业资格。
违反本条例规定，擅自进行胎儿性别鉴定的，由县级以上卫生健康行政主管部门处以1000元以上3000元以下的罚款，没收违法所得，并由其所在单位或上级主管部门给予处分。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def fine_ff808181927f0e7b0192940528ed30e5 := inBand 100000 300000
theorem rule_ff808181927f0e7b0192940528ed30e5 (fen : Nat) :
    fine_ff808181927f0e7b0192940528ed30e5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181927f0e7b0192940528ed30e5 99999, fine_ff808181927f0e7b0192940528ed30e5 100000, fine_ff808181927f0e7b0192940528ed30e5 300000, fine_ff808181927f0e7b0192940528ed30e5 300001) =
    (false, true, true, false) := by decide

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文
第三十六条　擅自举办民办学校的，由县级以上教育或者人力资源社会保障行政部门责令限期补办审批手续；逾期未达到审批条件的，责令停止招生，退还所收取费用，有违法所得的，没收违法所得；逾期未补办审批手续的，责令停止招生，退还所收取费用，有违法所得的，没收违法所得，并处2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def fine_4028abcc61277793016127dbfedf1ac8 := inBand 2000000 5000000
theorem rule_4028abcc61277793016127dbfedf1ac8 (fen : Nat) :
    fine_4028abcc61277793016127dbfedf1ac8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127dbfedf1ac8 1999999, fine_4028abcc61277793016127dbfedf1ac8 2000000, fine_4028abcc61277793016127dbfedf1ac8 5000000, fine_4028abcc61277793016127dbfedf1ac8 5000001) =
    (false, true, true, false) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文
第四十六条　违反本条例第二十五条第一款规定的，由无线电管理机构予以公告，限期当事人自行拆除。当事人在法定期限内不申请行政复议或者提起行政诉讼，又不拆除的，无线电管理机构可以依法强制拆除；情节严重的，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_4028abcc61277793016128429bed0217 := inBand 1000000 10000000
theorem rule_4028abcc61277793016128429bed0217 (fen : Nat) :
    fine_4028abcc61277793016128429bed0217 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128429bed0217 999999, fine_4028abcc61277793016128429bed0217 1000000, fine_4028abcc61277793016128429bed0217 10000000, fine_4028abcc61277793016128429bed0217 10000001) =
    (false, true, true, false) := by decide

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文
第三十五条　违反本条例第二十二条规定的，由县级以上气象主管机构责令改正，给予警告，并处1万元以上3万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_ff8080816e4e1a67016e5aaf0858334c := inBand 1000000 3000000
theorem rule_ff8080816e4e1a67016e5aaf0858334c (fen : Nat) :
    fine_ff8080816e4e1a67016e5aaf0858334c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816e4e1a67016e5aaf0858334c 999999, fine_ff8080816e4e1a67016e5aaf0858334c 1000000, fine_ff8080816e4e1a67016e5aaf0858334c 3000000, fine_ff8080816e4e1a67016e5aaf0858334c 3000001) =
    (false, true, true, false) := by decide

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文
第三十二条　未经省气象主管部门同意，擅自在气象探测环境保护范围内进行对气象探测有不利影响的工程建设或者其他活动的，由县级以上气象主管部门责令限期拆除、改正；情节严重又拒不改正的，可以并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f1276019292fdd2193491 := inBand 500000 5000000
theorem rule_ff808181927f1276019292fdd2193491 (fen : Nat) :
    fine_ff808181927f1276019292fdd2193491 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f1276019292fdd2193491 499999, fine_ff808181927f1276019292fdd2193491 500000, fine_ff808181927f1276019292fdd2193491 5000000, fine_ff808181927f1276019292fdd2193491 5000001) =
    (false, true, true, false) := by decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文
第四十条　违反本条例规定，侵占、损毁和擅自移动气象灾害防御设施的，由县级以上气象主管机构责令改正，限期恢复原状或者采取其他补救措施；逾期不改正的，处1000元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff808181927f0931019292fcd7f530de := inBand 100000 1000000
theorem rule_ff808181927f0931019292fcd7f530de (fen : Nat) :
    fine_ff808181927f0931019292fcd7f530de fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f0931019292fcd7f530de 99999, fine_ff808181927f0931019292fcd7f530de 100000, fine_ff808181927f0931019292fcd7f530de 1000000, fine_ff808181927f0931019292fcd7f530de 1000001) =
    (false, true, true, false) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文
第三十四条　违反本条例第二十五条第三款规定的，由县级以上水行政主管部门责令停止违法行为，限期恢复原状，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_2c90e5ba6200715a01630adc12d33eec := inBand 50000 100000
theorem rule_2c90e5ba6200715a01630adc12d33eec (fen : Nat) :
    fine_2c90e5ba6200715a01630adc12d33eec fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_2c90e5ba6200715a01630adc12d33eec 49999, fine_2c90e5ba6200715a01630adc12d33eec 50000, fine_2c90e5ba6200715a01630adc12d33eec 100000, fine_2c90e5ba6200715a01630adc12d33eec 100001) =
    (false, true, true, false) := by decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文
第三十八条　违反本条例规定，损坏或者擅自占用水土流失监测站点设施设备的，责令停止侵害并赔偿损失，处1万元以上3万元以下的罚款。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_ff808181927f09310192942e46173782 := inBand 1000000 3000000
theorem rule_ff808181927f09310192942e46173782 (fen : Nat) :
    fine_ff808181927f09310192942e46173782 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f09310192942e46173782 999999, fine_ff808181927f09310192942e46173782 1000000, fine_ff808181927f09310192942e46173782 3000000, fine_ff808181927f09310192942e46173782 3000001) =
    (false, true, true, false) := by decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文
第九条　省水文机构受理设立专用水文测站申请后，应当对申请材料进行审查，自收到申请书之日起20日内作出决定。决定批准的，应当同时签发批准文件；决定不批准的，应当书面说明理由。
期限余量 · 「自收到申请书之日起20日内」
-/
def left_ff808181927f0e7b019292f403f12c67 := remaining .day 20
theorem rule_ff808181927f0e7b019292f403f12c67 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019292f403f12c67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b019292f403f12c67 .day 19, left_ff808181927f0e7b019292f403f12c67 .day 20, left_ff808181927f0e7b019292f403f12c67 .day 21, left_ff808181927f0e7b019292f403f12c67 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文
第二十六条　法律援助人员所属单位应当自收到安排或者指派通知书之日起5日内与受援人或者其法定代理人、近亲属签订委托协议和授权委托书，但因受援人原因或者其他客观原因无法按时签订的除外。
期限余量 · 「自收到安排或者指派通知书之日起5日内」
-/
def left_ff8081819ad93f33019addde29743146 := remaining .day 5
theorem rule_ff8081819ad93f33019addde29743146 (used : Nat) :
    (∃ r : Int, left_ff8081819ad93f33019addde29743146 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819ad93f33019addde29743146 .day 4, left_ff8081819ad93f33019addde29743146 .day 5, left_ff8081819ad93f33019addde29743146 .day 6, left_ff8081819ad93f33019addde29743146 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文
第十四条　流动人口服务机构和公安派出所应当自受理领取、变更、补领、换领《云南省居住证》申请之日起5个工作日内审验发证；使用智能卡居住证的地区，审验发证时间可以延长至30日。
期限余量 · 「自受理领取、变更、补领、换领《云南省居住证》申请之日起5个工作日内」
-/
def left_4028abcc6127779301612836ee857672 := remaining .workday 5
theorem rule_4028abcc6127779301612836ee857672 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612836ee857672 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612836ee857672 .workday 4, left_4028abcc6127779301612836ee857672 .workday 5, left_4028abcc6127779301612836ee857672 .workday 6, left_4028abcc6127779301612836ee857672 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文
第二十一条　使用财政资金的测绘项目和涉及测绘的其他使用财政资金的项目，有关部门在批准立项前应当书面征求本级人民政府测绘地理信息主管部门的意见。测绘地理信息主管部门应当自收到征求意见材料之日起5个工作日内，向征求意见的部门反馈意见。有适宜测绘成果的，应当充分利用已有的适宜的测绘成果，避免重复测绘。
期限余量 · 「自收到征求意见材料之日起5个工作日内」
-/
def left_ff808081713927d1017162e1c68231d0 := remaining .workday 5
theorem rule_ff808081713927d1017162e1c68231d0 (used : Nat) :
    (∃ r : Int, left_ff808081713927d1017162e1c68231d0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081713927d1017162e1c68231d0 .workday 4, left_ff808081713927d1017162e1c68231d0 .workday 5, left_ff808081713927d1017162e1c68231d0 .workday 6, left_ff808081713927d1017162e1c68231d0 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文
第十七条　经营者以邮购、电视购物、网上购物方式销售商品的，应当按照承诺向消费者提供商品，并保证商品的质量、性能等与承诺相一致。未对提供商品时限作出承诺的，应当自收到消费者汇款之日起三日内交寄商品。所售商品及其质量与所作承诺不一致的，消费者可以自收到商品之日起七日内退货；经营者应当退回消费者的购货款，支付因退货而发生的合理费用，并不得以商品折旧等为由扣减应退货款。
期限余量 · 「自收到商品之日起七日内」
-/
def left_4028abcc61277793016127d4efff13f5 := remaining .day 7
theorem rule_4028abcc61277793016127d4efff13f5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d4efff13f5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127d4efff13f5 .day 6, left_4028abcc61277793016127d4efff13f5 .day 7, left_4028abcc61277793016127d4efff13f5 .day 8, left_4028abcc61277793016127d4efff13f5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文
第四十五条　违反本条例第二十条规定的，责令停止施工、停止使用或者停产停业，并处3万元以上30万元以下罚款。
罚款区间 · 「3万元以上30万元以下罚款」
-/
def fine_ff80808175265dd40176b132c70c2db8 := inBand 3000000 30000000
theorem rule_ff80808175265dd40176b132c70c2db8 (fen : Nat) :
    fine_ff80808175265dd40176b132c70c2db8 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff80808175265dd40176b132c70c2db8 2999999, fine_ff80808175265dd40176b132c70c2db8 3000000, fine_ff80808175265dd40176b132c70c2db8 30000000, fine_ff80808175265dd40176b132c70c2db8 30000001) =
    (false, true, true, false) := by decide

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文
第二十一条　违反本条例第十八条第一款规定，不实施强制性清洁生产审核的，由县级以上环境保护行政主管部门责令改正，给予警告；逾期不改的，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_4028abcc61277793016127d5c1e814c1 := inBand 1000000 10000000
theorem rule_4028abcc61277793016127d5c1e814c1 (fen : Nat) :
    fine_4028abcc61277793016127d5c1e814c1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d5c1e814c1 999999, fine_4028abcc61277793016127d5c1e814c1 1000000, fine_4028abcc61277793016127d5c1e814c1 10000000, fine_4028abcc61277793016127d5c1e814c1 10000001) =
    (false, true, true, false) := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文
第四十七条　在渔业水域倾倒渔获物或者遗弃渔具的，责令清除；拒不清除的，处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_4028abcc612777930161284750d10666 := inBand 50000 500000
theorem rule_4028abcc612777930161284750d10666 (fen : Nat) :
    fine_4028abcc612777930161284750d10666 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161284750d10666 49999, fine_4028abcc612777930161284750d10666 50000, fine_4028abcc612777930161284750d10666 500000, fine_4028abcc612777930161284750d10666 500001) =
    (false, true, true, false) := by decide

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文
第四十条　违反本条例规定，建设项目擅自占用省级重要湿地的，由县级以上人民政府林业草原等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米500元以上2000元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181999a5c1a0199c6a07d4530af := inBand 50000 200000
theorem rule_ff808181999a5c1a0199c6a07d4530af (fen : Nat) :
    fine_ff808181999a5c1a0199c6a07d4530af fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181999a5c1a0199c6a07d4530af 49999, fine_ff808181999a5c1a0199c6a07d4530af 50000, fine_ff808181999a5c1a0199c6a07d4530af 200000, fine_ff808181999a5c1a0199c6a07d4530af 200001) =
    (false, true, true, false) := by decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文
第七十九条　违反本条例规定，在生态保护缓冲区内有下列行为之一的，由有关主管部门按照职责分工予以处罚：
（一）新建、改建、扩建生态保护缓冲区内禁止建设的项目，以及新建、改建、扩建排污口（城镇污水集中处理设施排污口除外）、工业园区、陵园、墓地的，由生态环境、自然资源、住房城乡建设、民政等主管部门依法查处；
（二）爆破、取土、挖砂、采石、采矿的，由公安机关、自然资源主管部门依法查处；
（三）违法排污、占用、开采、开垦、填埋等破坏湿地的，由滇池管理综合执法机构依法查处；
（四）畜禽规模养殖的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报县级以上人民政府责令拆除或者关闭；
（五）在入湖河道清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品的，予以警告，可以并处200元以上1000元以下罚款；
（六）违反规定垂钓的，责令停止违法行为，没收渔获物，情节严重的，并处1000元以下罚款，没收钓具。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff8081819ff54a6401a1380a82fd2702 := inBand 20000 100000
theorem rule_ff8081819ff54a6401a1380a82fd2702 (fen : Nat) :
    fine_ff8081819ff54a6401a1380a82fd2702 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a1380a82fd2702 19999, fine_ff8081819ff54a6401a1380a82fd2702 20000, fine_ff8081819ff54a6401a1380a82fd2702 100000, fine_ff8081819ff54a6401a1380a82fd2702 100001) =
    (false, true, true, false) := by decide

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文
第三十条　违反本条例第十五条第二款规定的，由澄江化石地管理机构责令改正，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc612777930161282be3a76eec := inBand 1000000 5000000
theorem rule_4028abcc612777930161282be3a76eec (fen : Nat) :
    fine_4028abcc612777930161282be3a76eec fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282be3a76eec 999999, fine_4028abcc612777930161282be3a76eec 1000000, fine_4028abcc612777930161282be3a76eec 5000000, fine_4028abcc612777930161282be3a76eec 5000001) =
    (false, true, true, false) := by decide

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文
第十三条　县级以上人民政府工程建设管理部门应当依法对燃气设施工程建设进行监督管理。
燃气设施建设工程完工后，建设单位应当依法组织竣工验收，未经验收或者验收不合格的，不得交付使用，燃气经营企业不得供气。燃气设施建设单位应当自竣工验收合格之日起15日内，将竣工验收情况报燃气管理部门备案。
建筑区划红线内居民用户专有燃气设施以外的燃气设施建设工程的竣工验收，建设单位应当通知承担供气服务的燃气经营企业参加。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_ff80818188c8b06b018904c98c72458f := remaining .day 15
theorem rule_ff80818188c8b06b018904c98c72458f (used : Nat) :
    (∃ r : Int, left_ff80818188c8b06b018904c98c72458f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188c8b06b018904c98c72458f .day 14, left_ff80818188c8b06b018904c98c72458f .day 15, left_ff80818188c8b06b018904c98c72458f .day 16, left_ff80818188c8b06b018904c98c72458f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文
第四十四条　违反本条例第三十三条第一、二项和第三十六条的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，处10万元以上50万元以下罚款；并报经有批准权的人民政府批准，依法责令拆除或者关闭。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def fine_ff8081819ff54ab801a1380236e90e5c := inBand 10000000 50000000
theorem rule_ff8081819ff54ab801a1380236e90e5c (fen : Nat) :
    fine_ff8081819ff54ab801a1380236e90e5c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a1380236e90e5c 9999999, fine_ff8081819ff54ab801a1380236e90e5c 10000000, fine_ff8081819ff54ab801a1380236e90e5c 50000000, fine_ff8081819ff54ab801a1380236e90e5c 50000001) =
    (false, true, true, false) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文
第四十六条　违反本条例第十条规定的，由乡镇人民政府、街道办事处责令停止建设、限期改正；拒不改正的，由城市管理综合行政执法部门依法查封施工现场、强制拆除，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127e8ecf3283d := inBand 500000 2000000
theorem rule_4028abcc61277793016127e8ecf3283d (fen : Nat) :
    fine_4028abcc61277793016127e8ecf3283d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127e8ecf3283d 499999, fine_4028abcc61277793016127e8ecf3283d 500000, fine_4028abcc61277793016127e8ecf3283d 2000000, fine_4028abcc61277793016127e8ecf3283d 2000001) =
    (false, true, true, false) := by decide

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文
第三十六条　在自然保护区擅自引入外来物种的，由保护区管理机构或者县级以上人民政府林业、农业、卫生等行政主管部门责令改正，没收物种资源和违法所得，并处5万元以上15万元以下罚款。
罚款区间 · 「5万元以上15万元以下罚款」
-/
def fine_ff8081819ff54a6401a1380596012698 := inBand 5000000 15000000
theorem rule_ff8081819ff54a6401a1380596012698 (fen : Nat) :
    fine_ff8081819ff54a6401a1380596012698 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (fine_ff8081819ff54a6401a1380596012698 4999999, fine_ff8081819ff54a6401a1380596012698 5000000, fine_ff8081819ff54a6401a1380596012698 15000000, fine_ff8081819ff54a6401a1380596012698 15000001) =
    (false, true, true, false) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文
第三十一条　违反本条例第二十条规定的，由省电信管理机构责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081819e48b3aa019e9551e2ae2719 := inBand 2000000 10000000
theorem rule_ff8081819e48b3aa019e9551e2ae2719 (fen : Nat) :
    fine_ff8081819e48b3aa019e9551e2ae2719 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819e48b3aa019e9551e2ae2719 1999999, fine_ff8081819e48b3aa019e9551e2ae2719 2000000, fine_ff8081819e48b3aa019e9551e2ae2719 10000000, fine_ff8081819e48b3aa019e9551e2ae2719 10000001) =
    (false, true, true, false) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文
第三十条　废旧电力设施器材收购单位或者个人应当建立收购台账，台账的保存期限应当不少于2年。
单位或者个人在收购废旧电力设施器材时，应当查验出售人出具的证明和清单，并如实登记。登记内容包括出售人的名称或者姓名、身份证号码、住址及电力设施器材的名称、数量、规格等情况。
单位或者个人不再经营收购废旧电力设施器材业务时，应当到原许可机关办理注销许可证手续。
在本条例施行前，已经营收购废旧电力设施器材业务的，应当自本条例实施之日起60日内办理许可手续。
期限余量 · 「自本条例实施之日起60日内」
-/
def left_ff808181927f12760193b886e9e87044 := remaining .day 60
theorem rule_ff808181927f12760193b886e9e87044 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193b886e9e87044 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f12760193b886e9e87044 .day 59, left_ff808181927f12760193b886e9e87044 .day 60, left_ff808181927f12760193b886e9e87044 .day 61, left_ff808181927f12760193b886e9e87044 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文
第十七条　采矿登记管理机关应当自收到采矿登记申请之日起7日内，作出是否受理的决定；自受理采矿登记申请之日起30日内作出准予登记或者不予登记的决定，并书面通知采矿权申请人。
准予登记的，采矿权申请人应当自收到通知之日起30日内到采矿登记管理机关办理登记手续，领取采矿许可证；逾期不登记的，视为放弃申请。
期限余量 · 「自受理采矿登记申请之日起30日内」
-/
def left_4028abcc61277793016127db06b319e7 := remaining .day 30
theorem rule_4028abcc61277793016127db06b319e7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127db06b319e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127db06b319e7 .day 29, left_4028abcc61277793016127db06b319e7 .day 30, left_4028abcc61277793016127db06b319e7 .day 31, left_4028abcc61277793016127db06b319e7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文
第十三条　缴费单位应当自登记成立或者变更之日起30日内，到社会保险经办机构办理社会保险登记手续，由社会保险经办机构审核发放社会保险登记证。
缴费单位和缴费个人应当自领取社会保险登记证之日起30日内，到主管地方税务机关办理缴费手续。
缴费单位和缴费个人依法终止缴费的，应当先向社会保险经办机构审核结算，然后到主管地方税务机关结清应缴纳或者欠缴的社会保险费，再到社会保险登记机构办理注销手续。
期限余量 · 「自登记成立或者变更之日起30日内」
-/
def left_4028abcc6127779301612850f71c10b6 := remaining .day 30
theorem rule_4028abcc6127779301612850f71c10b6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612850f71c10b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612850f71c10b6 .day 29, left_4028abcc6127779301612850f71c10b6 .day 30, left_4028abcc6127779301612850f71c10b6 .day 31, left_4028abcc6127779301612850f71c10b6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文
第三十六条　信用主体认为公共信用信息存在错误、遗漏或者侵犯其商业秘密、个人隐私等合法权益的，可以向公共信用信息提供单位、公共信用信息机构提出书面异议申请并说明理由。
公共信用信息提供单位、公共信用信息机构在收到异议材料之日起的1个工作日内作出异议标注，并在5个工作日内处理完毕。异议处理需要进行检验、检测、检疫、鉴定或者专家评审等情况的，所需时间不计入异议处理时间。经核查确认异议申请理由成立的，应当及时更正；异议申请理由不成立、决定不予更正的，应当说明理由，并将异议处理结果告知申请人。已共享到其他系统、网站的信用信息，有关单位应当自收到更正信息之日起3个工作日内处理完毕。
异议处理期间，相关信用信息应当进行异议标注，但不影响披露和使用。异议处理完毕后，应当取消异议标注。
期限余量 · 「自收到更正信息之日起3个工作日内」
-/
def left_ff808181844232f7018560fcfe513fe4 := remaining .workday 3
theorem rule_ff808181844232f7018560fcfe513fe4 (used : Nat) :
    (∃ r : Int, left_ff808181844232f7018560fcfe513fe4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181844232f7018560fcfe513fe4 .workday 2, left_ff808181844232f7018560fcfe513fe4 .workday 3, left_ff808181844232f7018560fcfe513fe4 .workday 4, left_ff808181844232f7018560fcfe513fe4 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文
第六十三条　房屋出租人、管理人、物业服务企业发现出租房屋内有涉毒违法犯罪活动未报告的，由公安机关对个人按照《中华人民共和国治安管理处罚法》的相关规定予以处罚；对单位予以警告，并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_2c90e5bb6200722a01630ad2e14e3f04 := inBand 1000000 3000000
theorem rule_2c90e5bb6200722a01630ad2e14e3f04 (fen : Nat) :
    fine_2c90e5bb6200722a01630ad2e14e3f04 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb6200722a01630ad2e14e3f04 999999, fine_2c90e5bb6200722a01630ad2e14e3f04 1000000, fine_2c90e5bb6200722a01630ad2e14e3f04 3000000, fine_2c90e5bb6200722a01630ad2e14e3f04 3000001) =
    (false, true, true, false) := by decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文
第六十六条　违反本条例规定的，由程海管理机构或者有关部门予以处罚：
（一）在生态保护核心区围湖造地、建鱼塘、围垦等非法侵占河湖水域，或者违法利用、占用河湖岸线的，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款；
（二）在水生生物保护区内从事生产性捕捞，或者在生态保护核心区其他水域禁捕期间从事天然渔业资源的生产性捕捞的，没收渔获物、违法所得以及用于违法活动的渔船、渔具和其他工具，并处1万元以上5万元以下罚款；采取电鱼、毒鱼、炸鱼等方式捕捞，或者有其他严重情节的，并处5万元以上50万元以下罚款；
（三）在生态保护核心区网箱、围栏（网）养殖的，责令改正，限期拆除养殖设施；
（四）在程海水域养殖、投放外来物种或者其他非本地物种种质资源的，责令限期捕回，处10万元以下罚款；造成严重后果的，处10万元以上100万元以下罚款；逾期不捕回的，由有关人民政府农业农村主管部门代为捕回或者采取降低负面影响的措施，所需费用由违法者承担；
（五）在生态保护核心区放牧的，责令停止违法行为，可以处500元以上1000元以下罚款；
（六）在生态保护核心区湖岸滩地搭棚、摆摊、设点经营、野炊、露营的，责令改正，处200元以上500元以下罚款；情节严重或者拒不改正的，处500元以上1000元以下罚款；
（七）在生态保护核心区违反规定垂钓的，责令改正，可以处警告或者1000元以下罚款；
（八）在生态保护核心区使用泡沫制品、轮胎、塑料渔船等简易浮动设施载人入湖的，责令停止违法行为，处200元以上1000元以下罚款；
（九）在程海水体、入湖河道清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品的，责令改正，处50元以上200元以下罚款；情节严重或者拒不改正的，处500元以上1000元以下罚款；
（十）在生态保护核心区新建、改建、扩建不符合本条例规定的建（构）筑物、设施或者在生态保护缓冲区新建或者擅自改建、扩建不符合本条例规定的建（构）筑物的，责令停止建设，限期拆除；逾期不拆除的，依法强制拆除；
（十一）在生态保护核心区、生态保护缓冲区畜禽规模养殖的，责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报县级以上人民政府责令拆除或者关闭；
（十二）在程海流域损毁或者擅自移动界桩、标识的，依法赔偿损失，责令限期恢复，处500元以上2000元以下罚款；
（十三）在程海流域擅自倾倒、抛撒、堆放或者焚烧生活垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处10万元以上100万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，责令改正，处100元以上1000元以下罚款；
（十四）未经批准擅自取水，或者未依照批准的取水许可规定条件取水的，责令停止违法行为，限期采取补救措施，处2万元以上10万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「100元以上1000元以下罚款」
-/
def fine_ff8081819ff54ab801a13459d1d47fae := inBand 10000 100000
theorem rule_ff8081819ff54ab801a13459d1d47fae (fen : Nat) :
    fine_ff8081819ff54ab801a13459d1d47fae fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a13459d1d47fae 9999, fine_ff8081819ff54ab801a13459d1d47fae 10000, fine_ff8081819ff54ab801a13459d1d47fae 100000, fine_ff8081819ff54ab801a13459d1d47fae 100001) =
    (false, true, true, false) := by decide

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文
第二十七条　县级以上红十字会应当按照募捐方案、捐赠协议或者捐赠人意愿管理使用捐赠财产，不得擅自改变用途。确需改变用途的，应当征得捐赠人的书面同意。无法联系到捐赠人的，应当通过公告方式寻找捐赠人，公告满30日，仍无法取得联系的，可以拟订使用计划，提交本级执行委员会审定后使用捐赠财产，使用情况应当向社会公布。
对于没有具体使用意向的捐赠财产，依法根据红十字事业发展的需要使用，并在项目实施结束后90日内向捐赠人反馈使用情况。
捐赠人有权向红十字会查询、复制其所捐赠财产使用、管理的相关资料，红十字会应当自捐赠人提出申请之日起的15日内提供相关资料。
县级以上红十字会违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向民政部门投诉、举报或者向人民法院提起诉讼。
期限余量 · 「15日内」
-/
def left_ff8081818e750bc6018ec58e10a317c7 := remaining .day 15
theorem rule_ff8081818e750bc6018ec58e10a317c7 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ec58e10a317c7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818e750bc6018ec58e10a317c7 .day 14, left_ff8081818e750bc6018ec58e10a317c7 .day 15, left_ff8081818e750bc6018ec58e10a317c7 .day 16, left_ff8081818e750bc6018ec58e10a317c7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文
第二十五条　违反本条例第十九条规定，擅自更改、歪曲、贬损纳西族东巴文化原貌和内涵或者未规范使用"东巴"字样的，由所在地的县级以上人民政府文化和旅游行政部门责令改正；情节严重的，处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff808081713927d1017162ef1a6c3240 := inBand 200000 1000000
theorem rule_ff808081713927d1017162ef1a6c3240 (fen : Nat) :
    fine_ff808081713927d1017162ef1a6c3240 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081713927d1017162ef1a6c3240 199999, fine_ff808081713927d1017162ef1a6c3240 200000, fine_ff808081713927d1017162ef1a6c3240 1000000, fine_ff808081713927d1017162ef1a6c3240 1000001) =
    (false, true, true, false) := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文
第二十一条　利用统计调查损害社会公共利益或者进行欺诈活动的，由县级以上人民政府统计机构责令改正，没收违法所得，并对企业事业单位或者其他组织处1万元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff8081817d283474017d46aafa036ecb := inBand 1000000 5000000
theorem rule_ff8081817d283474017d46aafa036ecb (fen : Nat) :
    fine_ff8081817d283474017d46aafa036ecb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817d283474017d46aafa036ecb 999999, fine_ff8081817d283474017d46aafa036ecb 1000000, fine_ff8081817d283474017d46aafa036ecb 5000000, fine_ff8081817d283474017d46aafa036ecb 5000001) =
    (false, true, true, false) := by decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文
第五十二条　禁止以欺骗方式诱导老年人消费。
乡（镇）人民政府、街道办事处应当组织开展老年人预防诈骗知识宣传活动，及时制止、举报向老年人恶意推销保健品、食品、药品、器材等产品或者服务的行为。
金融机构应当向办理转账、汇款或者购买金融产品等业务的老年人提示风险，必要时对老年人风险承担能力进行评估，并建议其成年子女或者亲属陪同。
公安、市场监管、金融监管等部门应当及时受理老年人的投诉、控告、举报，实行首办责任制；依法查处针对老年人的传销、诈骗、非法集资等违法行为。
经营者通过会议、讲座等方式向老年人销售商品或者服务的，老年人有权自购买之日起7日内提出退货退款，无需说明理由。
期限余量 · 「自购买之日起7日内」
-/
def left_2c90e5ba692e7f82016a0b99ad857086 := remaining .day 7
theorem rule_2c90e5ba692e7f82016a0b99ad857086 (used : Nat) :
    (∃ r : Int, left_2c90e5ba692e7f82016a0b99ad857086 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5ba692e7f82016a0b99ad857086 .day 6, left_2c90e5ba692e7f82016a0b99ad857086 .day 7, left_2c90e5ba692e7f82016a0b99ad857086 .day 8, left_2c90e5ba692e7f82016a0b99ad857086 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文
第十二条　鉴定结果应当自鉴定结束之日起十五日内公布并通知申请鉴定人，申请鉴定人可以向职业技能鉴定机构查询。职业技能鉴定机构应当在接到查询之日起五日内给予答复。
申请鉴定人对鉴定结果有异议的，可以向劳动保障行政部门提出，劳动保障行政部门应当在七日内决定是否受理，并在三十日内作出处理决定。
理论考试或者操作技能考核单项合格的成绩，有效期限为二年，未合格的项目，申请鉴定人可以在二年内申请补考。
期限余量 · 「自鉴定结束之日起十五日内」
-/
def left_4028abcc61277793016127e40a542314 := remaining .day 15
theorem rule_4028abcc61277793016127e40a542314 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e40a542314 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127e40a542314 .day 14, left_4028abcc61277793016127e40a542314 .day 15, left_4028abcc61277793016127e40a542314 .day 16, left_4028abcc61277793016127e40a542314 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文
第三十一条　对侵犯职工代表大会职权和打击报复职工代表的，县级以上地方总工会可以要求其改正，或者提请县级以上人民政府及其有关部门依法处理，有关部门应当在90内处理完毕，并在处理完毕后15日内将处理结果通报工会。
期限余量 · 「15日内」
-/
def left_4028abcc61277793016127c80e8208ee := remaining .day 15
theorem rule_4028abcc61277793016127c80e8208ee (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c80e8208ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c80e8208ee .day 14, left_4028abcc61277793016127c80e8208ee .day 15, left_4028abcc61277793016127c80e8208ee .day 16, left_4028abcc61277793016127c80e8208ee .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文
第二十六条　职工患职业病或者因工负伤，按照国家和本省规定享受工伤保险待遇。
用人单位应当自事故伤害发生之日或者职工被诊断、鉴定为职业病之日起30日内向统筹地区劳动保障行政部门提出工伤认定申请。用人单位未提出工伤认定申请的，工伤职工或者其直系亲属、工会组织在事故伤害发生之日或者被诊断、鉴定为职业病之日起1年内，可以直接向用人单位所在地统筹地区劳动保障行政部门提出工伤认定申请。
用人单位未按照规定参加工伤保险，职工发生工伤的，由该用人单位按照国家和本省工伤保险待遇的有关规定支付费用。
期限余量 · 「自事故伤害发生之日或者职工被诊断、鉴定为职业病之日起30日内」
-/
def left_4028abcc61277793016127e83423276d := remaining .day 30
theorem rule_4028abcc61277793016127e83423276d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e83423276d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e83423276d .day 29, left_4028abcc61277793016127e83423276d .day 30, left_4028abcc61277793016127e83423276d .day 31, left_4028abcc61277793016127e83423276d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文
第十九条　违反本条例第十三条第四款规定的，由自然保护区管理机构责令其改正，并根据情节轻重处以100元以上3000元以下的罚款。
罚款区间 · 「100元以上3000元以下的罚款」
-/
def fine_ff8081817d283644017d46b83efc695d := inBand 10000 300000
theorem rule_ff8081817d283644017d46b83efc695d (fen : Nat) :
    fine_ff8081817d283644017d46b83efc695d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 290000 :=
  offset_iff 10000 300000 fen (by decide)
example : (fine_ff8081817d283644017d46b83efc695d 9999, fine_ff8081817d283644017d46b83efc695d 10000, fine_ff8081817d283644017d46b83efc695d 300000, fine_ff8081817d283644017d46b83efc695d 300001) =
    (false, true, true, false) := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文
第五十六条　经营性公共场所的经营者有下列情形之一的，由县级以上卫生健康行政主管部门责令限期改正，给予警告，可以并处500元以上5000元以下罚款；逾期不改正的，责令停业整顿；情节严重的，由原发证部门依法吊销其营业许可证件：
（一）未在营业场所醒目位置摆放安全套或设置安全套发售设施的；
（二）未组织直接为顾客服务的人员每半年进行一次艾滋病检测，或者安排未取得艾滋病检测健康合格证明的人员直接为顾客服务的。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff808081752b7d4301764523c3ac67cc := inBand 50000 500000
theorem rule_ff808081752b7d4301764523c3ac67cc (fen : Nat) :
    fine_ff808081752b7d4301764523c3ac67cc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808081752b7d4301764523c3ac67cc 49999, fine_ff808081752b7d4301764523c3ac67cc 50000, fine_ff808081752b7d4301764523c3ac67cc 500000, fine_ff808081752b7d4301764523c3ac67cc 500001) =
    (false, true, true, false) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文
第二十四条　经营洗浴、游泳、水上娱乐和洗车等特殊用水行业的建设项目，应当采取节水措施，并对排放水进行综合利用。未采取节水措施和对排放水未综合利用的，由水行政主管部门或者其他供水行政主管部门给予警告，责令限期改正；逾期不改正的，处5000元以上2万元以下罚款，并削减其用水指标。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127dfbacd1e9c := inBand 500000 2000000
theorem rule_4028abcc61277793016127dfbacd1e9c (fen : Nat) :
    fine_4028abcc61277793016127dfbacd1e9c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127dfbacd1e9c 499999, fine_4028abcc61277793016127dfbacd1e9c 500000, fine_4028abcc61277793016127dfbacd1e9c 2000000, fine_4028abcc61277793016127dfbacd1e9c 2000001) =
    (false, true, true, false) := by decide

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文
第十九条　重点用能单位违反本条例第七条规定，虚报、拒报能源利用状况报告的，由省级人民政府节能行政主管部门责令限期改正，逾期不改的，可处1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016128441524038b := inBand 100000 1000000
theorem rule_4028abcc61277793016128441524038b (fen : Nat) :
    fine_4028abcc61277793016128441524038b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128441524038b 99999, fine_4028abcc61277793016128441524038b 100000, fine_4028abcc61277793016128441524038b 1000000, fine_4028abcc61277793016128441524038b 1000001) =
    (false, true, true, false) := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文
第三十九条　违反本条例第二十七条第二款规定的，由省农业、林业行政主管部门依据各自的职权责令侵权人停止侵权行为，没收违法所得，并处违法所得1倍以上5倍以下罚款；没有违法所得的，处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127e9072b2858 := inBand 100000 1000000
theorem rule_4028abcc61277793016127e9072b2858 (fen : Nat) :
    fine_4028abcc61277793016127e9072b2858 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127e9072b2858 99999, fine_4028abcc61277793016127e9072b2858 100000, fine_4028abcc61277793016127e9072b2858 1000000, fine_4028abcc61277793016127e9072b2858 1000001) =
    (false, true, true, false) := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文
第四十三条　发布虚假药品广告和其他违法药品广告的，由广告监督管理部门和药品监督管理部门自确定其违法行为之日起15日内，分别按照各自职责依法作出行政处理决定。
期限余量 · 「自确定其违法行为之日起15日内」
-/
def left_ff808181927f0e7b01929408b0a2310e := remaining .day 15
theorem rule_ff808181927f0e7b01929408b0a2310e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01929408b0a2310e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01929408b0a2310e .day 14, left_ff808181927f0e7b01929408b0a2310e .day 15, left_ff808181927f0e7b01929408b0a2310e .day 16, left_ff808181927f0e7b01929408b0a2310e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文
第十条　准予登记的行业协会，应当自收到登记管理机关作出准予登记的决定之日起3个月内召开会员（会员代表）大会，通过章程，选举产生组织机构和行业协会负责人，并向登记管理机关报送有关材料，申请领取《社会团体法人登记证书》。
登记管理机关应当自收到申请材料之日起20日内，作出决定。对符合条件的，发给《社会团体法人登记证书》；不符合条件的，书面说明理由。
期限余量 · 「自收到申请材料之日起20日内」
-/
def left_4028abcc61277793016127e7a06526cf := remaining .day 20
theorem rule_4028abcc61277793016127e7a06526cf (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e7a06526cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127e7a06526cf .day 19, left_4028abcc61277793016127e7a06526cf .day 20, left_4028abcc61277793016127e7a06526cf .day 21, left_4028abcc61277793016127e7a06526cf .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文
第十七条　收费单位未使用财政部门统一制发的收费票据的，依法责令改正，处以1000元以上3000元以下的罚款。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def fine_4028abcc6127779301612851c4b5117e := inBand 100000 300000
theorem rule_4028abcc6127779301612851c4b5117e (fen : Nat) :
    fine_4028abcc6127779301612851c4b5117e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc6127779301612851c4b5117e 99999, fine_4028abcc6127779301612851c4b5117e 100000, fine_4028abcc6127779301612851c4b5117e 300000, fine_4028abcc6127779301612851c4b5117e 300001) =
    (false, true, true, false) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文
第六十四条　违反本条例第四十条规定，在赤水河干流和珍稀特有鱼类洄游的主要支流进行小水电开发的，由县级以上人民政府水行政部门责令停止违法行为，限期拆除相关设施，恢复原状，处10万元以上100万元以下罚款；逾期不拆除的，强制拆除，所需费用由建设单位承担。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def fine_ff8081819ff54ab801a01d35607d331c := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a01d35607d331c (fen : Nat) :
    fine_ff8081819ff54ab801a01d35607d331c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a01d35607d331c 9999999, fine_ff8081819ff54ab801a01d35607d331c 10000000, fine_ff8081819ff54ab801a01d35607d331c 100000000, fine_ff8081819ff54ab801a01d35607d331c 100000001) =
    (false, true, true, false) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文
第二十七条　毗邻国家边境地区居民持边境地区入出境证件入境后，符合规定事由，停留的时间需要超出规定期限的，应当在入境后3日内到公安机关办理相应证件；为毗邻国家边境地区居民留宿提供条件的单位和个人应当按照规定在24小时内到公安机关办理登记或者向公安机关报告登记信息。
毗邻国家边境地区居民进入我方边境地区进行临时劳务用工的，应当按照规定办理相关手续；用工方应当自用工之日起3日内，到公安机关申报登记。
边境地区居民与毗邻国家边境地区居民通婚的，应当办理合法有效的婚姻登记；边境县级人民政府及其民政部门、公安机关应当加强教育引导，将其纳入规范管理，并提供婚姻登记便利，外事部门应当加强与邻国有关部门的沟通协调，为边境地区居民办理跨国婚姻登记提供帮助。
期限余量 · 「自用工之日起3日内」
-/
def left_4028abcc61277793016127ddf05f1cb5 := remaining .day 3
theorem rule_4028abcc61277793016127ddf05f1cb5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ddf05f1cb5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127ddf05f1cb5 .day 2, left_4028abcc61277793016127ddf05f1cb5 .day 3, left_4028abcc61277793016127ddf05f1cb5 .day 4, left_4028abcc61277793016127ddf05f1cb5 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文
第三十条　供水、供电、供气等部门违反本规定，为违法建筑提供经营用水、用电、用气的，由违法建筑处置部门或者乡（镇）人民政府责令停止违法行为，没收违法所得，可以并处1万元以上3万元以下罚款。
建设工程设计、施工、监理单位违反本规定，承揽违法建筑的项目设计、施工作业或者监理业务的，由违法建筑处置部门或者乡（镇）人民政府责令停止违法行为，没收违法所得，并处2万元以上6万元以下罚款；情节严重的，由颁发资质证书的机关吊销资质证书。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081817d283474017d46b4a3836f3a := inBand 1000000 3000000
theorem rule_ff8081817d283474017d46b4a3836f3a (fen : Nat) :
    fine_ff8081817d283474017d46b4a3836f3a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817d283474017d46b4a3836f3a 999999, fine_ff8081817d283474017d46b4a3836f3a 1000000, fine_ff8081817d283474017d46b4a3836f3a 3000000, fine_ff8081817d283474017d46b4a3836f3a 3000001) =
    (false, true, true, false) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文
第九条　新购机动车应当自购买之日起30日内到公安机关交通管理部门申办注册登记后，方可上道路行驶。尚未登记的机动车，需要临时上道路行驶的，应当取得临时行驶车号牌。机动车应当按注册登记时的使用性质使用。
期限余量 · 「自购买之日起30日内」
-/
def left_ff808181844230ec0185622941f57b24 := remaining .day 30
theorem rule_ff808181844230ec0185622941f57b24 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0185622941f57b24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844230ec0185622941f57b24 .day 29, left_ff808181844230ec0185622941f57b24 .day 30, left_ff808181844230ec0185622941f57b24 .day 31, left_ff808181844230ec0185622941f57b24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文
第四十八条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令停止违法行为或者责令改正，处5000元以上1万元以下罚款；第一项至第四项的行为，有违法所得的，没收违法所得；情节严重的，由原许可机关吊销其经营许可或者取消相应的经营范围：
（一）道路运输经营者、道路运输相关业务经营者丧失、部分丧失许可条件或者超出许可范围经营的；
（二）货运经营者违反规定承运限运、禁运货物或者危险品的；
（三）机动车驾驶员培训机构异地培训的；
（四）机动车驾驶员培训机构未按照规定执行统一的教学大纲教学的。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def fine_ff8081817d283474017d46a2164c6df7 := inBand 500000 1000000
theorem rule_ff8081817d283474017d46a2164c6df7 (fen : Nat) :
    fine_ff8081817d283474017d46a2164c6df7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081817d283474017d46a2164c6df7 499999, fine_ff8081817d283474017d46a2164c6df7 500000, fine_ff8081817d283474017d46a2164c6df7 1000000, fine_ff8081817d283474017d46a2164c6df7 1000001) =
    (false, true, true, false) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文
第二十四条　邮政企业应当建立健全服务质量管理制度，在营业网点公布监督电话和设置投诉信箱。
邮政企业及其分支机构接到用户举报或者投诉后，国内业务应当在30日内、国际业务应当在60日内将处理结果答复用户。用户对处理结果不满意的，可以向邮政管理机构申诉。邮政管理机构应当进行处理或者调解，并自接到申诉之日起30日内作出答复。
期限余量 · 「自接到申诉之日起30日内」
-/
def left_4028abcc61277793016127c8f3c509ca := remaining .day 30
theorem rule_4028abcc61277793016127c8f3c509ca (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c8f3c509ca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c8f3c509ca .day 29, left_4028abcc61277793016127c8f3c509ca .day 30, left_4028abcc61277793016127c8f3c509ca .day 31, left_4028abcc61277793016127c8f3c509ca .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文
第三十三条　违反本条例规定，在入湖河道管控范围内有下列行为，由有关主管部门予以处罚：
（一）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的，由生态环境主管部门或者湖泊管理机构责令改正，处10万元以上100万元以下罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（二）擅自填堵、覆盖入湖河道影响河势稳定、危害河岸堤防安全、妨碍河道行洪的，由水行政主管部门或者湖泊管理机构责令停止违法行为，限期拆除违法建（构）筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法者承担，并处1万元以上10万元以下罚款。擅自围垦入湖河道的，由水行政主管部门或者湖泊管理机构责令停止违法行为，恢复原状或者采取其他补救措施，处1万元以上5万元以下罚款；既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担；
（三）建设畜禽养殖场的，由生态环境主管部门或者湖泊管理机构责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场的，由生态环境主管部门责令停止违法行为，处10万元以上50万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（四）在入湖河道清洗装贮过油类、有毒有害污染物的车辆或者容器的，由生态环境主管部门或者湖泊管理机构责令停止违法行为，采取治理措施消除污染，处2万元以上20万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，生态环境主管部门或者湖泊管理机构可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「10万元以上100万元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13810ff7f0a55 := inBand 10000000 100000000
theorem rule_ff808181a0bc9b0a01a13810ff7f0a55 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13810ff7f0a55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13810ff7f0a55 9999999, fine_ff808181a0bc9b0a01a13810ff7f0a55 10000000, fine_ff808181a0bc9b0a01a13810ff7f0a55 100000000, fine_ff808181a0bc9b0a01a13810ff7f0a55 100000001) =
    (false, true, true, false) := by decide

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文
第四十二条　违反本条例第三十四条规定的，铁路运输企业有权制止，由公安机关责令改正；拒不改正的，对单位处1万元以上5万元以下罚款，对个人处500元以上2000元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff808181a0bc9b0a01a12de6e2504bce := inBand 1000000 5000000
theorem rule_ff808181a0bc9b0a01a12de6e2504bce (fen : Nat) :
    fine_ff808181a0bc9b0a01a12de6e2504bce fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a12de6e2504bce 999999, fine_ff808181a0bc9b0a01a12de6e2504bce 1000000, fine_ff808181a0bc9b0a01a12de6e2504bce 5000000, fine_ff808181a0bc9b0a01a12de6e2504bce 5000001) =
    (false, true, true, false) := by decide

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文
第十八条　新建、扩建、改建建设工程，应当避免对地震监测设施和地震观测环境造成危害。建设国家和省重点工程，确实无法避免造成危害的，建设单位应当按照地震工作主管部门的要求，增建抗干扰设施；不能增建抗干扰设施的，应当新建地震监测设施，所需费用由建设单位承担。
对地震观测环境保护范围内的建设工程项目，规划主管部门在依法核发选址意见书或者规划许可证前，应当征求地震工作主管部门的意见。地震工作主管部门应当自收到材料之日起15日内提出意见。
单位或者个人在地震观测环境保护范围内从事活动，可能对地震监测设施造成临时性干扰的，应当将相关情况告知所在地地震工作主管部门。地震工作主管部门应当根据干扰程度要求其采取相应措施，所需费用由造成干扰的单位或者个人承担。
期限余量 · 「自收到材料之日起15日内」
-/
def left_ff808181927f127601929407d9783a5d := remaining .day 15
theorem rule_ff808181927f127601929407d9783a5d (used : Nat) :
    (∃ r : Int, left_ff808181927f127601929407d9783a5d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601929407d9783a5d .day 14, left_ff808181927f127601929407d9783a5d .day 15, left_ff808181927f127601929407d9783a5d .day 16, left_ff808181927f127601929407d9783a5d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第七十条　违反本条例第二十三条、第二十四条规定的，由管理机构予以处罚：
（一）新建、改建、扩建陵园、墓地的，责令限期拆除；逾期不拆除的，依法强制拆除，拆除迁移费用由陵园经营者或者责任人承担；
（二）畜禽规模养殖的，责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并责令拆除或者关闭；
（三）放牧的，予以警告，可以并处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff8081819ff54a6401a1380c6af42733 := inBand 20000 100000
theorem rule_ff8081819ff54a6401a1380c6af42733 (fen : Nat) :
    fine_ff8081819ff54a6401a1380c6af42733 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a1380c6af42733 19999, fine_ff8081819ff54a6401a1380c6af42733 20000, fine_ff8081819ff54a6401a1380c6af42733 100000, fine_ff8081819ff54a6401a1380c6af42733 100001) =
    (false, true, true, false) := by decide

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文
第二十七条　违反本条例规定，人工繁育省重点保护陆生野生动物未备案的，由县级人民政府林业草原主管部门责令限期改正；逾期不改正的，处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff8081819e48b3aa019e9582061e2d62 := inBand 50000 200000
theorem rule_ff8081819e48b3aa019e9582061e2d62 (fen : Nat) :
    fine_ff8081819e48b3aa019e9582061e2d62 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819e48b3aa019e9582061e2d62 49999, fine_ff8081819e48b3aa019e9582061e2d62 50000, fine_ff8081819e48b3aa019e9582061e2d62 200000, fine_ff8081819e48b3aa019e9582061e2d62 200001) =
    (false, true, true, false) := by decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文
第十四条　企业应当自集体合同生效之日起十日内向全体职工公布集体合同文本。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_4028abcc61277793016127d9bce318a3 := remaining .day 10
theorem rule_4028abcc61277793016127d9bce318a3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d9bce318a3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127d9bce318a3 .day 9, left_4028abcc61277793016127d9bce318a3 .day 10, left_4028abcc61277793016127d9bce318a3 .day 11, left_4028abcc61277793016127d9bce318a3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文
第四十三条　境外组织或者个人违反本条例第十四条规定，由县级以上人民政府文化行政主管部门责令改正，给予警告，没收违法所得及调查中取得的实物、资料；情节严重的，对境外组织并处10万元以上50万元以下的罚款，对境外个人并处1万元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def fine_4028abcc61277793016127df95441e74 := inBand 10000000 50000000
theorem rule_4028abcc61277793016127df95441e74 (fen : Nat) :
    fine_4028abcc61277793016127df95441e74 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc61277793016127df95441e74 9999999, fine_4028abcc61277793016127df95441e74 10000000, fine_4028abcc61277793016127df95441e74 50000000, fine_4028abcc61277793016127df95441e74 50000001) =
    (false, true, true, false) := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文
第三十九条　非税收入代理银行违反规定，占用非税收入资金或者发生拒收、压票行为，不及时汇划资金的，由财政部门会同人民银行通报批评；情节严重的，由财政部门取消其代理资格，五年内不得再代理。
非税收入代理银行违反规定延解、占压非税收入资金的，由财政部门处延解、占压数额的10%以上30%以下的罚款；并对直接负责的主管人员和其他直接责任人员处3000元以上5万元以下的罚款。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def fine_4028abcc61277793016127ea18872988 := inBand 300000 5000000
theorem rule_4028abcc61277793016127ea18872988 (fen : Nat) :
    fine_4028abcc61277793016127ea18872988 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127ea18872988 299999, fine_4028abcc61277793016127ea18872988 300000, fine_4028abcc61277793016127ea18872988 5000000, fine_4028abcc61277793016127ea18872988 5000001) =
    (false, true, true, false) := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文
第四十八条　人大常委会批准本级决算后，本级人民政府财政部门应当在20日内向本级各部门批复决算，同时将批复的部门决算抄送本级人大财经委、人大常委会预算工委，并报告批复的汇总分析情况。
期限余量 · 「20日内」
-/
def left_ff80818182257d32018262b8c0f1330c := remaining .day 20
theorem rule_ff80818182257d32018262b8c0f1330c (used : Nat) :
    (∃ r : Int, left_ff80818182257d32018262b8c0f1330c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818182257d32018262b8c0f1330c .day 19, left_ff80818182257d32018262b8c0f1330c .day 20, left_ff80818182257d32018262b8c0f1330c .day 21, left_ff80818182257d32018262b8c0f1330c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第四十八条　违反本条例第三十六条第二款规定的，由风景名胜区管理机构责令改正，可以并处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff8081817d283474017d46a777d26e6a := inBand 10000 50000
theorem rule_ff8081817d283474017d46a777d26e6a (fen : Nat) :
    fine_ff8081817d283474017d46a777d26e6a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817d283474017d46a777d26e6a 9999, fine_ff8081817d283474017d46a777d26e6a 10000, fine_ff8081817d283474017d46a777d26e6a 50000, fine_ff8081817d283474017d46a777d26e6a 50001) =
    (false, true, true, false) := by decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文
第九条　申请勘查龙陵黄龙玉资源，由省国土资源行政主管部门审批登记，颁发矿种为玉石（黄龙玉）的勘查许可证。申请开采龙陵黄龙玉资源，储量规模在中型以上的，由省国土资源行政主管部门审批登记，颁发矿种为玉石（黄龙玉）的采矿许可证；储量规模为小型的，由保山市国土资源行政主管部门审批登记，颁发矿种为玉石（黄龙玉）的采矿许可证。
龙陵黄龙玉小型储量规模的划分标准由省国土资源行政主管部门会同龙陵县人民政府确定。
申请办理勘查、采矿许可证，应当事先报龙陵县人民政府提出意见。探矿权、采矿权人应当自取得勘查、采矿许可之日起10日内，持勘查、采矿许可证和相关资料到龙陵县国土资源行政主管部门备案，接受其监督管理。
期限余量 · 「自取得勘查、采矿许可之日起10日内」
-/
def left_4028abcc61277793016127d176681117 := remaining .day 10
theorem rule_4028abcc61277793016127d176681117 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d176681117 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127d176681117 .day 9, left_4028abcc61277793016127d176681117 .day 10, left_4028abcc61277793016127d176681117 .day 11, left_4028abcc61277793016127d176681117 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
