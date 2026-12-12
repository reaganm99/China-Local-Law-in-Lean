import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文
第二十五条　发生重大事故，由学校所在地县级以上人民政府组织教育、公安、卫生健康、应急管理、市场监管等有关行政主管部门组成联合调查组进行事故调查，并自事故发生之日起三十日内提出事故调查处理意见。法律、法规另有规定的，从其规定。
期限余量 · 「自事故发生之日起三十日内」
-/
def left_ff8081817ddb1774017de4f5888614b1 := remaining .day 30
theorem rule_ff8081817ddb1774017de4f5888614b1 (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de4f5888614b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ddb1774017de4f5888614b1 .day 29, left_ff8081817ddb1774017de4f5888614b1 .day 30, left_ff8081817ddb1774017de4f5888614b1 .day 31, left_ff8081817ddb1774017de4f5888614b1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文
第三十一条　违反本条例第二十条第二项至第七项规定，由古梨树保护管理机构责令停止违法行为、恢复原状或者采取其他补救措施；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818d0c98f0018d114f6dfb147a := inBand 50000 500000
theorem rule_ff8081818d0c98f0018d114f6dfb147a (fen : Nat) :
    fine_ff8081818d0c98f0018d114f6dfb147a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818d0c98f0018d114f6dfb147a 49999, fine_ff8081818d0c98f0018d114f6dfb147a 50000, fine_ff8081818d0c98f0018d114f6dfb147a 500000, fine_ff8081818d0c98f0018d114f6dfb147a 500001) =
    (false, true, true, false) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文
第十条　市、县（区）供水行政主管部门和相关部门应当建立健全供水工作投诉举报制度，向社会公开投诉举报电话、通讯地址、电子邮箱等信息，畅通投诉举报渠道。
供水行政主管部门和相关部门应当自接到投诉举报之日起五个工作日内做出处理，并将处理情况告知投诉举报人。
期限余量 · 「自接到投诉举报之日起五个工作日内」
-/
def left_ff80818187c29b140187e4a49b1e51b2 := remaining .workday 5
theorem rule_ff80818187c29b140187e4a49b1e51b2 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b140187e4a49b1e51b2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818187c29b140187e4a49b1e51b2 .workday 4, left_ff80818187c29b140187e4a49b1e51b2 .workday 5, left_ff80818187c29b140187e4a49b1e51b2 .workday 6, left_ff80818187c29b140187e4a49b1e51b2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文
第五十一条　违反本条例第三十六条规定，擅自处置热源和供热共用管网的所有权和经营权的，由县（区）行政主管部门责令限期改正，并处以三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff80818179b2ae250179d608d85e2d00 := inBand 3000000 5000000
theorem rule_ff80818179b2ae250179d608d85e2d00 (fen : Nat) :
    fine_ff80818179b2ae250179d608d85e2d00 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff80818179b2ae250179d608d85e2d00 2999999, fine_ff80818179b2ae250179d608d85e2d00 3000000, fine_ff80818179b2ae250179d608d85e2d00 5000000, fine_ff80818179b2ae250179d608d85e2d00 5000001) =
    (false, true, true, false) := by decide

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文
第二十四条　违反本条例规定，对不履行控制吸烟责任的场所管理者和经营者，由相关监管和执法部门责令改正，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817dc68c03017de4ea110935b0 := inBand 200000 1000000
theorem rule_ff8081817dc68c03017de4ea110935b0 (fen : Nat) :
    fine_ff8081817dc68c03017de4ea110935b0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817dc68c03017de4ea110935b0 199999, fine_ff8081817dc68c03017de4ea110935b0 200000, fine_ff8081817dc68c03017de4ea110935b0 1000000, fine_ff8081817dc68c03017de4ea110935b0 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文
第二十六条　养犬人的相关信息发生变更的，养犬人应当自变更之日起十五日内，到原犬只登记机关办理变更登记。
期限余量 · 「自变更之日起十五日内」
-/
def left_4028abcc6127779301612805195646c1 := remaining .day 15
theorem rule_4028abcc6127779301612805195646c1 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612805195646c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612805195646c1 .day 14, left_4028abcc6127779301612805195646c1 .day 15, left_4028abcc6127779301612805195646c1 .day 16, left_4028abcc6127779301612805195646c1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文
第二十五条　养老机构设立应当符合国家有关规定，依法办理登记等相关手续。
养老机构应当在收住老年人后十个工作日内依法办理备案。
期限余量 · 「十个工作日内」
-/
def left_ff80818197f7595f01981b6db5a6734c := remaining .workday 10
theorem rule_ff80818197f7595f01981b6db5a6734c (used : Nat) :
    (∃ r : Int, left_ff80818197f7595f01981b6db5a6734c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818197f7595f01981b6db5a6734c .workday 9, left_ff80818197f7595f01981b6db5a6734c .workday 10, left_ff80818197f7595f01981b6db5a6734c .workday 11, left_ff80818197f7595f01981b6db5a6734c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文
第三十七条　违反本条例规定，造成水资源浪费，由县（区）南北两山绿化主管部门责令改正，赔偿损失，并处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec0a1801e061d := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ec0a1801e061d (fen : Nat) :
    fine_ff8080816eb1afb8016ec0a1801e061d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0a1801e061d 99999, fine_ff8080816eb1afb8016ec0a1801e061d 100000, fine_ff8080816eb1afb8016ec0a1801e061d 1000000, fine_ff8080816eb1afb8016ec0a1801e061d 1000001) =
    (false, true, true, false) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文
第四十条　在乡规划、村规划区内使用农村集体建设用地进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当依据乡规划、村庄规划编制的建设工程设计方案等材料，向乡、镇人民政府提出申请。乡、镇人民政府应当自收到材料之日起五个工作日内报城乡规划主管部门，城乡规划主管部门应当在受理之日起二十日内作出是否核发乡村建设规划许可证的决定。
期限余量 · 「自收到材料之日起五个工作日内」
-/
def left_ff8081817dc68c03017de4e5dd2d356d := remaining .workday 5
theorem rule_ff8081817dc68c03017de4e5dd2d356d (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017de4e5dd2d356d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817dc68c03017de4e5dd2d356d .workday 4, left_ff8081817dc68c03017de4e5dd2d356d .workday 5, left_ff8081817dc68c03017de4e5dd2d356d .workday 6, left_ff8081817dc68c03017de4e5dd2d356d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文
第四十一条　交通运输主管部门及其所属的道路运输管理机构、公共汽车客运经营者应当建立完善投诉处理制度，接受对违反本条例行为的投诉。
自受理投诉之日起五个工作日内将处理结果告知投诉人。
期限余量 · 「自受理投诉之日起五个工作日内」
-/
def left_4028abcc6127779301612829541e6c29 := remaining .workday 5
theorem rule_4028abcc6127779301612829541e6c29 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612829541e6c29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612829541e6c29 .workday 4, left_4028abcc6127779301612829541e6c29 .workday 5, left_4028abcc6127779301612829541e6c29 .workday 6, left_4028abcc6127779301612829541e6c29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文
第二十三条　有下列行为之一的单位或个人，由市、区（县）城市园林绿化行政主管部门予以处罚:
（一）违反本办法第十条规定，擅自改变园林绿化建设设计方案或未按批准的设计方案施工的，责令其停止施工、限期改正或者采取其他补救措施；
（二）违反本办法第十七、十九条规定，擅自占用或临时占用城市绿化用地逾期不归还的，责令其限期归还、恢复原状，并对责任单位处以五千元以上五万元以下的罚款，对个人处以一千元以上一万元以下的罚款；
（三）违反本办法第十五、十六、二十条规定，擅自砍伐、移植、修剪树木的，责令其停止侵害，补栽或采取补救措施，并处以砍伐、移植树木价格五倍的罚款，处以修剪树木每株五百元以上一千元以下的罚款；砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或死亡的，每株处以一万元以上十万元以下的罚款，构成犯罪的，依法追究刑事责任；
（四）违反本办法第二十二条第（一）、（三）、（四）、（五）项规定的，责令其停止侵害；情节较重的，可处以五百元以上三千元以下的罚款；
（五）违反本办法第二十二条第（二）项规定的，责令其限期迁出或者拆除，可处以五千元以上五万元以下的罚款；
（六）违反本办法第二十二条第（七）项规定的，责令其限期改正，恢复原状，可处以一万元以上三万元以下的罚款；
（七）违反本办法第二十二条第（八）、（九）项规定的，除责令其采取救护措施外，可处以二千元以下的罚款。
上述行为造成损失的，应负赔偿责任，赔偿标准由市人民政府规定；应当给予治安处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80818179c0e42e0179d602722a3176 := inBand 1000000 3000000
theorem rule_ff80818179c0e42e0179d602722a3176 (fen : Nat) :
    fine_ff80818179c0e42e0179d602722a3176 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818179c0e42e0179d602722a3176 999999, fine_ff80818179c0e42e0179d602722a3176 1000000, fine_ff80818179c0e42e0179d602722a3176 3000000, fine_ff80818179c0e42e0179d602722a3176 3000001) =
    (false, true, true, false) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文
第三十一条　违反本办法第十条第一、第二款规定的，由市容环境卫生主管部门给予警告，责令其限期改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff541ea01a03db89bd6499b := inBand 10000 50000
theorem rule_ff8081819ff541ea01a03db89bd6499b (fen : Nat) :
    fine_ff8081819ff541ea01a03db89bd6499b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a03db89bd6499b 9999, fine_ff8081819ff541ea01a03db89bd6499b 10000, fine_ff8081819ff541ea01a03db89bd6499b 50000, fine_ff8081819ff541ea01a03db89bd6499b 50001) =
    (false, true, true, false) := by decide

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文
第二十一条　违反本办法规定，有下列行为之一的单位和个人，按照管理职责分工分别由市、县（区）城市节约用水主管部门视情节予以处罚：
（一）城市新建、扩建、改建房屋未按照规定安装节水型便器水箱和配件，或者未按照要求更换淘汰便器水箱和配件，对漏水严重的便器水箱和配件未按期进行维修或者更新的，责令房屋产权单位限期改正，按照测算漏水量月累计征收三至五倍加价水费，并可按照每套便器水箱配件处以三十元以上一百元以下的罚款。
（二）生活用水不安装分户计量水表，或者不按照水表分户计量收费而实行包费制的，责令有关单位限期改正；逾期不改正的，可以按照每户一百元计算处以罚款。
（三）城市新建、扩建、改建工程项目未按照规定配套建设节约用水设施，或者未经验收、验收不合格而擅自使用的，责令建设单位停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「三十元以上一百元以下的罚款」
-/
def fine_ff8081818d0c93b6018d1135451b19a0 := inBand 3000 10000
theorem rule_ff8081818d0c93b6018d1135451b19a0 (fen : Nat) :
    fine_ff8081818d0c93b6018d1135451b19a0 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (fine_ff8081818d0c93b6018d1135451b19a0 2999, fine_ff8081818d0c93b6018d1135451b19a0 3000, fine_ff8081818d0c93b6018d1135451b19a0 10000, fine_ff8081818d0c93b6018d1135451b19a0 10001) =
    (false, true, true, false) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文
第六十五条　违反本条例规定，在黄河风情线沿线、城市绿地、广场、河道等公共场所焚烧祭祀品的，由市、县（区）城管部门、兰州黄河风情线大景区管理机构等责令改正，拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff541ea01a03dbcef3c49a3 := inBand 5000 20000
theorem rule_ff8081819ff541ea01a03dbcef3c49a3 (fen : Nat) :
    fine_ff8081819ff541ea01a03dbcef3c49a3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a03dbcef3c49a3 4999, fine_ff8081819ff541ea01a03dbcef3c49a3 5000, fine_ff8081819ff541ea01a03dbcef3c49a3 20000, fine_ff8081819ff541ea01a03dbcef3c49a3 20001) =
    (false, true, true, false) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文
第十一条　申请从事巡游车经营的，应当向市、县（区）交通运输主管部门提出申请。
依照前款规定收到申请的交通运输主管部门应当自受理之日起十日内，作出许可或者不予许可的决定。予以许可的，应当在十日内向申请人颁发道路运输经营许可证；不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理之日起十日内」
-/
def left_ff808181968021090196c25920da4c34 := remaining .day 10
theorem rule_ff808181968021090196c25920da4c34 (used : Nat) :
    (∃ r : Int, left_ff808181968021090196c25920da4c34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181968021090196c25920da4c34 .day 9, left_ff808181968021090196c25920da4c34 .day 10, left_ff808181968021090196c25920da4c34 .day 11, left_ff808181968021090196c25920da4c34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文
第五十四条　违反本条例第三十四条规定，损坏、侵占城市道路的，由市政设施行政主管部门或者其他有关部门责令限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081818c24df58018d0ade770f69e8 := inBand 200000 2000000
theorem rule_ff8081818c24df58018d0ade770f69e8 (fen : Nat) :
    fine_ff8081818c24df58018d0ade770f69e8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818c24df58018d0ade770f69e8 199999, fine_ff8081818c24df58018d0ade770f69e8 200000, fine_ff8081818c24df58018d0ade770f69e8 2000000, fine_ff8081818c24df58018d0ade770f69e8 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文
第三十五条　违反本条例第二十二条之规定，由农业行政主管部门责令改正，没收违法所得，并处以两千元以上两万元以下罚款。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def fine_ff80818179b2ae250179d5fcbc0b2c99 := inBand 200000 2000000
theorem rule_ff80818179b2ae250179d5fcbc0b2c99 (fen : Nat) :
    fine_ff80818179b2ae250179d5fcbc0b2c99 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818179b2ae250179d5fcbc0b2c99 199999, fine_ff80818179b2ae250179d5fcbc0b2c99 200000, fine_ff80818179b2ae250179d5fcbc0b2c99 2000000, fine_ff80818179b2ae250179d5fcbc0b2c99 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文
第五十一条　违反本条例规定，侵占人工影响天气作业场地、毁坏作业设备、设施，建设妨碍人工影响天气作业的建(构)筑物和其他设施的，由市、县（区）气象主管机构责令改正，可并处五百元以上一千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff808081736ba742017456b29ba010bf := inBand 50000 100000
theorem rule_ff808081736ba742017456b29ba010bf (fen : Nat) :
    fine_ff808081736ba742017456b29ba010bf fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808081736ba742017456b29ba010bf 49999, fine_ff808081736ba742017456b29ba010bf 50000, fine_ff808081736ba742017456b29ba010bf 100000, fine_ff808081736ba742017456b29ba010bf 100001) =
    (false, true, true, false) := by decide

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文
第十条　清真食品的生产、经营者有下列行为之一的，由市、县（区）人民政府视情节给予处罚：
（一）未采取本办法规定的组织管理措施，人员配备不符合要求的，予以警告，并责令限期改正。拒不改正的，可对企业处以一千元以上五千元以下的罚款，对个体工商户处以五十元以上二百元以下的罚款。
（二）不办理清真食品许可手续和专用标志生产、经营清真食品的，予以警告，并责令限期补办；逾期末补办或拒不补办的，可对企业处以一千元以上五千元以下的罚款，对个体工商户处以五十元以上二百元以下的罚款；伪造、转让、转借专用标志，或者办有清真食品许可手续但经营非清真食品的，加倍处罚。
（三）生产、经营清真肉食品或其它无包装清真食品不与非清真食品区分，或者设施工具不保证专用的，予以警告，并责令限期改正；拒不改正或造成后果的，可对企业处以五千元以上一万元以下的罚款，对个体工商户处以二百元以上一千元以下的罚款。
（四）包装上标有"清真"字样的食品未经市民族事务行政管理部门或其委托组织鉴定、监制，印制标有"清真"字样的印刷品未经市民族事务行政管理部门审核同意的，责令限期报审并补办手续。拒不报审或名不符实的，没收有关物品和违法所得，并可处违法所得一至三倍的罚款。违反本办法规定，经处罚后仍不改正的，不得继续生产、经营清真食品。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_4028abcc61277793016127f86dc93908 := inBand 20000 100000
theorem rule_4028abcc61277793016127f86dc93908 (fen : Nat) :
    fine_4028abcc61277793016127f86dc93908 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127f86dc93908 19999, fine_4028abcc61277793016127f86dc93908 20000, fine_4028abcc61277793016127f86dc93908 100000, fine_4028abcc61277793016127f86dc93908 100001) =
    (false, true, true, false) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文
第三十五条　违反本条例规定，饭店、酒店、宾馆经营者对在其市容环境卫生责任区域内燃放烟花爆竹行为不履行劝阻义务、造成燃放事实的，由公安部门予以警告，情节严重的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081817dc68c03017de4f368613616 := inBand 100000 500000
theorem rule_ff8081817dc68c03017de4f368613616 (fen : Nat) :
    fine_ff8081817dc68c03017de4f368613616 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817dc68c03017de4f368613616 99999, fine_ff8081817dc68c03017de4f368613616 100000, fine_ff8081817dc68c03017de4f368613616 500000, fine_ff8081817dc68c03017de4f368613616 500001) =
    (false, true, true, false) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文
第十四条　燃气设施建设工程竣工后，建设单位应当组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况报县（区）燃气管理部门备案，同时向城建档案管理机构移交工程建设档案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_2c90e5b96c128b4c016dc7e8dd41333b := remaining .day 15
theorem rule_2c90e5b96c128b4c016dc7e8dd41333b (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016dc7e8dd41333b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96c128b4c016dc7e8dd41333b .day 14, left_2c90e5b96c128b4c016dc7e8dd41333b .day 15, left_2c90e5b96c128b4c016dc7e8dd41333b .day 16, left_2c90e5b96c128b4c016dc7e8dd41333b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文
第四十二条　从事经营性病媒生物预防控制服务的单位和个人应当自注册登记之日起十个工作日内，向市爱卫办备案。由市爱卫办对备案的病媒生物预防控制服务机构的相关情况进行公示，以方便需要服务的单位和个人进行选择。
从事经营性病媒生物预防控制服务单位和个人应当具备相应的资质。
期限余量 · 「自注册登记之日起十个工作日内」
-/
def left_ff8081817dc68c03017de4d346e33515 := remaining .workday 10
theorem rule_ff8081817dc68c03017de4d346e33515 (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017de4d346e33515 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817dc68c03017de4d346e33515 .workday 9, left_ff8081817dc68c03017de4d346e33515 .workday 10, left_ff8081817dc68c03017de4d346e33515 .workday 11, left_ff8081817dc68c03017de4d346e33515 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文
第三十四条　住宅物业的建设单位在办理销售手续前，应当持建设项目核准或者备案文件、建设用地规划许可证、建设用地使用权证书、项目规划设计方案等资料，向项目所在地区（县）住房和城乡建设行政主管部门申请划分物业管理区域。区（县）住房和城乡建设行政主管部门应当自收到申请之日起二十日内，按照本条例第三十三条的规定进行物业管理区域划分。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff80808176d83e4a0176e00b24870cb1 := remaining .day 20
theorem rule_ff80808176d83e4a0176e00b24870cb1 (used : Nat) :
    (∃ r : Int, left_ff80808176d83e4a0176e00b24870cb1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808176d83e4a0176e00b24870cb1 .day 19, left_ff80808176d83e4a0176e00b24870cb1 .day 20, left_ff80808176d83e4a0176e00b24870cb1 .day 21, left_ff80808176d83e4a0176e00b24870cb1 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文
第二十三条　市、县（区）人民政府应当鼓励和支持企业增加对研究开发、技术创新和推广应用的投入。
企业新技术、新工艺、新产品研究开发费用可税前列支并加计扣除。税务机关对企业申报的研究开发项目有异议的，可以要求企业提供科学技术行政部门的意见书，同级科学技术行政部门应当在五个工作日内出具。企业用于科学技术研究开发的固定资产可以按照国家有关规定，加速折旧。
期限余量 · 「五个工作日内」
-/
def left_ff8081817ddb1774017de4ee7702145e := remaining .workday 5
theorem rule_ff8081817ddb1774017de4ee7702145e (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de4ee7702145e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817ddb1774017de4ee7702145e .workday 4, left_ff8081817ddb1774017de4ee7702145e .workday 5, left_ff8081817ddb1774017de4ee7702145e .workday 6, left_ff8081817ddb1774017de4ee7702145e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文
第五十一条　违反本条例第二十八条规定的，由县级以上药监部门予以警告，责令限期改正，并处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161280b78d44c58 := inBand 200000 2000000
theorem rule_4028abcc612777930161280b78d44c58 (fen : Nat) :
    fine_4028abcc612777930161280b78d44c58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161280b78d44c58 199999, fine_4028abcc612777930161280b78d44c58 200000, fine_4028abcc612777930161280b78d44c58 2000000, fine_4028abcc612777930161280b78d44c58 2000001) =
    (false, true, true, false) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文
第三十八条　市交通运输主管部门和轨道交通运营单位应当分别建立投诉受理制度。
轨道交通运营单位应当自受理投诉之日起七个工作日内作出答复。乘客对未答复或者答复有异议的，可以向市交通运输主管部门投诉，市交通运输主管部门应当自受理乘客投诉之日起十五个工作日内作出答复。
期限余量 · 「自受理乘客投诉之日起十五个工作日内」
-/
def left_ff80818180adcc8a0180b5cd9ce51c70 := remaining .workday 15
theorem rule_ff80818180adcc8a0180b5cd9ce51c70 (used : Nat) :
    (∃ r : Int, left_ff80818180adcc8a0180b5cd9ce51c70 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818180adcc8a0180b5cd9ce51c70 .workday 14, left_ff80818180adcc8a0180b5cd9ce51c70 .workday 15, left_ff80818180adcc8a0180b5cd9ce51c70 .workday 16, left_ff80818180adcc8a0180b5cd9ce51c70 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文
第二十四条　共享自行车的使用人应当将共享自行车停放在设置有停放标志的停放区域或者电子围栏内，并服从城市管理部门和共享自行车运营单位的管理。
共享自行车运营单位应当利用移动互联网应用程序、手机短信明确告知使用人可停放区域和禁停区等相关信息，应当采取电子地图、电子围栏等技术措施规范使用人停车。共享自行车运营单位违反上述规定的，由交通运输主管部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818190734f1d0190baa6da875710 := inBand 100000 500000
theorem rule_ff80818190734f1d0190baa6da875710 (fen : Nat) :
    fine_ff80818190734f1d0190baa6da875710 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818190734f1d0190baa6da875710 99999, fine_ff80818190734f1d0190baa6da875710 100000, fine_ff80818190734f1d0190baa6da875710 500000, fine_ff80818190734f1d0190baa6da875710 500001) =
    (false, true, true, false) := by decide

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文
第四十七条　违反本条例第三十条第二款规定，活动结束后未在规定的期限内拆除设施、清理场地的，由大景区管理机构责令改正、限期恢复原状，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181915044450191c4d61a6800f7 := inBand 100000 500000
theorem rule_ff808181915044450191c4d61a6800f7 (fen : Nat) :
    fine_ff808181915044450191c4d61a6800f7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181915044450191c4d61a6800f7 99999, fine_ff808181915044450191c4d61a6800f7 100000, fine_ff808181915044450191c4d61a6800f7 500000, fine_ff808181915044450191c4d61a6800f7 500001) =
    (false, true, true, false) := by decide

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文
第二十一条　违反本条例第十一条规定，擅自移动或者破坏保护区界标及其保护设施，由保护区管理机构责令恢复原状，处以100元以上5000元以下的罚款。
罚款区间 · 「100元以上5000元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec094fc4f0324 := inBand 10000 500000
theorem rule_ff8080816eb1afb8016ec094fc4f0324 (fen : Nat) :
    fine_ff8080816eb1afb8016ec094fc4f0324 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec094fc4f0324 9999, fine_ff8080816eb1afb8016ec094fc4f0324 10000, fine_ff8080816eb1afb8016ec094fc4f0324 500000, fine_ff8080816eb1afb8016ec094fc4f0324 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
