import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文
第十三条　市专利管理部门应当自收到专利纠纷处理请求书和有关证据之日起七日内,决定是否立案受理,并书面通知请求人。决定立案受理的,市专利管理部门应当自立案受理之日起五日内,将请求书副本发送被请求人。
被请求人应当自收到请求书副本之日起十五日内提交答辩书。被请求人不提交答辩书的,不影响市专利管理部门对案件的处理。
期限余量 · 「自收到专利纠纷处理请求书和有关证据之日起七日内」
-/
def left_4028abcc612777930161288686363e1a := remaining .day 7
theorem rule_4028abcc612777930161288686363e1a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288686363e1a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161288686363e1a .day 6, left_4028abcc612777930161288686363e1a .day 7, left_4028abcc612777930161288686363e1a .day 8, left_4028abcc612777930161288686363e1a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文
第三十四条　建设单位违反本办法第十六条规定，不按时移交校舍场地和相关建设资料、不协助学校办理校舍产权登记的，由建设行政主管部门责令限期办理，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127df3da91e19 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127df3da91e19 (fen : Nat) :
    fine_4028abcc61277793016127df3da91e19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127df3da91e19 999999, fine_4028abcc61277793016127df3da91e19 1000000, fine_4028abcc61277793016127df3da91e19 5000000, fine_4028abcc61277793016127df3da91e19 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文
第十四条　代表在市人民代表大会会议期间提出的建议、批评和意见，由市人民代表大会会议秘书处负责受理和交办；代表在闭会期间提出的，由市人民代表大会常务委员会代表工作机构负责受理，并自收到之日起五个工作日内交办。
期限余量 · 「自收到之日起五个工作日内」
-/
def left_ff8081817b5e8676017b62887b3a090c := remaining .workday 5
theorem rule_ff8081817b5e8676017b62887b3a090c (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8676017b62887b3a090c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817b5e8676017b62887b3a090c .workday 4, left_ff8081817b5e8676017b62887b3a090c .workday 5, left_ff8081817b5e8676017b62887b3a090c .workday 6, left_ff8081817b5e8676017b62887b3a090c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文
第三十条　中介机构依托国家机关或者以国家机关的名义强制服务并收费的，由价格主管部门责令改正，没收违法所得，并处二千元以上一万元以下罚款。
国家机关及其工作人员指定或者暗示单位和个人接受特定中介机构的有偿服务的，由价格主管部门责令限期改正；对直接负责的主管人员和其他直接责任人员，由上级主管机关或者监察机关依法给予处分。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb5627b306aa := inBand 200000 1000000
theorem rule_ff8080816eb1afb8016ebb5627b306aa (fen : Nat) :
    fine_ff8080816eb1afb8016ebb5627b306aa fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb5627b306aa 199999, fine_ff8080816eb1afb8016ebb5627b306aa 200000, fine_ff8080816eb1afb8016ebb5627b306aa 1000000, fine_ff8080816eb1afb8016ebb5627b306aa 1000001) =
    (false, true, true, false) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文
第十一条　区（市）价格主管部门指定或者调整价格监测定点单位后，应当自指定或者调整之日起七日内报市价格主管部门备案。
期限余量 · 「自指定或者调整之日起七日内」
-/
def left_4028abcc61277793016127c75b870836 := remaining .day 7
theorem rule_4028abcc61277793016127c75b870836 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c75b870836 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127c75b870836 .day 6, left_4028abcc61277793016127c75b870836 .day 7, left_4028abcc61277793016127c75b870836 .day 8, left_4028abcc61277793016127c75b870836 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文
第二十六条　供热单位拟停业或者歇业的，应当在采暖期开始日的六个月前提出申请，市供热行政主管部门应当自收到申请之日起二十日内作出是否批准的决定。
供热单位在采暖期内不得停业、歇业。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff8080816eb1afb8016ebfe52a966131 := remaining .day 20
theorem rule_ff8080816eb1afb8016ebfe52a966131 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfe52a966131 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebfe52a966131 .day 19, left_ff8080816eb1afb8016ebfe52a966131 .day 20, left_ff8080816eb1afb8016ebfe52a966131 .day 21, left_ff8080816eb1afb8016ebfe52a966131 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文
第五十四条　停车场变更经营主体或者停业的，应当自变更、停业之日起十日内将相关信息上传停车场信息管理服务平台。
期限余量 · 「自变更、停业之日起十日内」
-/
def left_ff808181869cd8610186a12021025359 := remaining .day 10
theorem rule_ff808181869cd8610186a12021025359 (used : Nat) :
    (∃ r : Int, left_ff808181869cd8610186a12021025359 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181869cd8610186a12021025359 .day 9, left_ff808181869cd8610186a12021025359 .day 10, left_ff808181869cd8610186a12021025359 .day 11, left_ff808181869cd8610186a12021025359 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文
第十八条　违反本条例有关规定，单位不按照规定时间报送或者未据实报送本单位适龄公民人数的，由义务植树行政主管部门责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb006e3673cc := inBand 100000 300000
theorem rule_ff8080816eb1afb8016ebb006e3673cc (fen : Nat) :
    fine_ff8080816eb1afb8016ebb006e3673cc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb006e3673cc 99999, fine_ff8080816eb1afb8016ebb006e3673cc 100000, fine_ff8080816eb1afb8016ebb006e3673cc 300000, fine_ff8080816eb1afb8016ebb006e3673cc 300001) =
    (false, true, true, false) := by decide

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文
第十四条　临时占用、挖掘公路的,当事人应当向公路管理机构提出申请,经批准后方可施工,影响交通安全的,还须征得公安机关同意。因工程抢险等紧急情况须先行占用、挖掘公路的,当事人应当在事发后三日内补办有关手续。
占用、挖掘公路的,应当按照不低于公路原有的技术标准予以修复或者给予相应的补偿。
期限余量 · 「三日内」
-/
def left_4028abcc6127779301612837d4047759 := remaining .day 3
theorem rule_4028abcc6127779301612837d4047759 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612837d4047759 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612837d4047759 .day 2, left_4028abcc6127779301612837d4047759 .day 3, left_4028abcc6127779301612837d4047759 .day 4, left_4028abcc6127779301612837d4047759 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文
第二十一条　违反本条例规定，养犬人未为犬只接种狂犬病疫苗的，由兽医主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127e254972142 := inBand 20000 100000
theorem rule_4028abcc61277793016127e254972142 (fen : Nat) :
    fine_4028abcc61277793016127e254972142 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127e254972142 19999, fine_4028abcc61277793016127e254972142 20000, fine_4028abcc61277793016127e254972142 100000, fine_4028abcc61277793016127e254972142 100001) =
    (false, true, true, false) := by decide

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文
第五十条　养老服务设施的经营管理者擅自改变养老服务设施使用性质的，由民政部门责令改正，退还补贴资金等有关补助费用，处十万元以上五十万元以下罚款。
社区养老服务中心、养老机构未按照有关的服务标准或者规范提供服务的，由民政部门处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb5e32d308e5 := inBand 500000 3000000
theorem rule_ff8080816eb1afb8016ebb5e32d308e5 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb5e32d308e5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb5e32d308e5 499999, fine_ff8080816eb1afb8016ebb5e32d308e5 500000, fine_ff8080816eb1afb8016ebb5e32d308e5 3000000, fine_ff8080816eb1afb8016ebb5e32d308e5 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文
第四十五条　地方性法规公布后，应当及时在《青岛市人民代表大会常务委员会公报》上全文刊登，并自公布之日起十日内在《青岛日报》上全文刊登。
在《青岛市人民代表大会常务委员会公报》上刊登的地方性法规文本为标准文本。
期限余量 · 「自公布之日起十日内」
-/
def left_4028abcc61277793016127c69009075c := remaining .day 10
theorem rule_4028abcc61277793016127c69009075c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c69009075c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127c69009075c .day 9, left_4028abcc61277793016127c69009075c .day 10, left_4028abcc61277793016127c69009075c .day 11, left_4028abcc61277793016127c69009075c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文
第二十六条　人力资源和社会保障行政部门应当自接到投诉之日起五个工作日内作出是否受理的决定；不予受理的，应当书面告知并说明理由。
期限余量 · 「自接到投诉之日起五个工作日内」
-/
def left_ff8081817f214a63017f24b619d11d24 := remaining .workday 5
theorem rule_ff8081817f214a63017f24b619d11d24 (used : Nat) :
    (∃ r : Int, left_ff8081817f214a63017f24b619d11d24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817f214a63017f24b619d11d24 .workday 4, left_ff8081817f214a63017f24b619d11d24 .workday 5, left_ff8081817f214a63017f24b619d11d24 .workday 6, left_ff8081817f214a63017f24b619d11d24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文
第四十六条　违反本条例规定，堆放易燃、易爆和腐蚀性的物品，影响历史建筑和传统风貌建筑安全的，由市、区（市）保护主管部门责令改正，处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181862eda2a018635273ea024f6 := inBand 200000 2000000
theorem rule_ff808181862eda2a018635273ea024f6 (fen : Nat) :
    fine_ff808181862eda2a018635273ea024f6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181862eda2a018635273ea024f6 199999, fine_ff808181862eda2a018635273ea024f6 200000, fine_ff808181862eda2a018635273ea024f6 2000000, fine_ff808181862eda2a018635273ea024f6 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文
第三十三条　产权单位或者经营者擅自改变城乡居住区配建商业服务设施规划设计用途的，由规划主管部门责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127da59671942 := inBand 5000000 10000000
theorem rule_4028abcc61277793016127da59671942 (fen : Nat) :
    fine_4028abcc61277793016127da59671942 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127da59671942 4999999, fine_4028abcc61277793016127da59671942 5000000, fine_4028abcc61277793016127da59671942 10000000, fine_4028abcc61277793016127da59671942 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文
第十六条　市、区（市）人民政府应当自作出房屋征收决定之日起三日内在房屋征收范围内发布征收公告。征收公告应当载明征收补偿方案和行政复议、行政诉讼权利等事项。因实施保障性安居工程建设和旧城区改建而作出的房屋征收决定，应当报本级人民代表大会常务委员会备案。
区人民政府作出房屋征收决定前，应当将房屋征收决定的有关材料报市房屋征收部门审查。
自房屋征收公告发布之日起，有关部门应当停止办理征收范围内的本条例第九条第一款所列事项的手续。
期限余量 · 「自作出房屋征收决定之日起三日内」
-/
def left_4028abcc612777930161288fdb814679 := remaining .day 3
theorem rule_4028abcc612777930161288fdb814679 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288fdb814679 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161288fdb814679 .day 2, left_4028abcc612777930161288fdb814679 .day 3, left_4028abcc612777930161288fdb814679 .day 4, left_4028abcc612777930161288fdb814679 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文
第三十七条　违反本条例规定，擅自改变地下建（构）筑物使用性质或者用途的，按照相对集中行政处罚权的规定，由综合执法部门责令限期改正，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff80808172b5f24f01732d6b5be83a27 := inBand 3000000 10000000
theorem rule_ff80808172b5f24f01732d6b5be83a27 (fen : Nat) :
    fine_ff80808172b5f24f01732d6b5be83a27 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff80808172b5f24f01732d6b5be83a27 2999999, fine_ff80808172b5f24f01732d6b5be83a27 3000000, fine_ff80808172b5f24f01732d6b5be83a27 10000000, fine_ff80808172b5f24f01732d6b5be83a27 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文
第二十二条　新建、改建、扩建工程的地名标志应当在工程竣工时设置完成，其他的地名标志应当自地名公布之日起六十日内设置完成。
期限余量 · 「自地名公布之日起六十日内」
-/
def left_4028abcc61277793016128473a0c064f := remaining .day 60
theorem rule_4028abcc61277793016128473a0c064f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128473a0c064f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016128473a0c064f .day 59, left_4028abcc61277793016128473a0c064f .day 60, left_4028abcc61277793016128473a0c064f .day 61, left_4028abcc61277793016128473a0c064f .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文
第七十一条　任何单位和个人有权投诉、举报违反城乡规划的行为。城乡规划主管部门、城管执法部门应当自接到投诉举报之日起七日内进行核查、处理，将处理情况反馈投诉举报人，并不得泄露投诉举报人的身份信息。
新闻媒体应当积极开展对城乡规划编制和实施工作的宣传，加强对违反城乡规划法律、法规行为的舆论监督。
期限余量 · 「自接到投诉举报之日起七日内」
-/
def left_ff8080816eb1afb8016ebfdcbf075ecd := remaining .day 7
theorem rule_ff8080816eb1afb8016ebfdcbf075ecd (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfdcbf075ecd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816eb1afb8016ebfdcbf075ecd .day 6, left_ff8080816eb1afb8016ebfdcbf075ecd .day 7, left_ff8080816eb1afb8016ebfdcbf075ecd .day 8, left_ff8080816eb1afb8016ebfdcbf075ecd .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文
第三十二条　供水企业应当将其供水区域、销售价格、服务事项的办理程序、服务承诺和责任赔偿等内容向社会公开。
供水企业应当建立投诉处理制度,公开投诉服务电话。对用户的投诉,供水企业应当自受理投诉之日起三日内作出答复。
期限余量 · 「自受理投诉之日起三日内」
-/
def left_ff8080816eb1afb8016ebfca1edc5a33 := remaining .day 3
theorem rule_ff8080816eb1afb8016ebfca1edc5a33 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfca1edc5a33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8080816eb1afb8016ebfca1edc5a33 .day 2, left_ff8080816eb1afb8016ebfca1edc5a33 .day 3, left_ff8080816eb1afb8016ebfca1edc5a33 .day 4, left_ff8080816eb1afb8016ebfca1edc5a33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文
第三十八条　市交通行政主管部门、县级市城市公共汽车客运管理部门和客运经营者应当建立投诉受理制度,公开投诉电话号码、通讯地址和电子邮件信箱,接受乘客和驾乘人员的投诉。市交通行政主管部门、县级市城市公共汽车客运管理部门对受理的投诉,应当自受理之日起二十日内调查处理完毕并答复投诉人;依法应当由其他部门调查处理的,应当及时移送其他部门。
期限余量 · 「自受理之日起二十日内」
-/
def left_4028abcc61277793016128231542651e := remaining .day 20
theorem rule_4028abcc61277793016128231542651e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128231542651e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128231542651e .day 19, left_4028abcc61277793016128231542651e .day 20, left_4028abcc61277793016128231542651e .day 21, left_4028abcc61277793016128231542651e .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文
第四十九条　地下管线工程建设单位违反本条例第二十三条规定，未按照要求设置相关标识或者辅助探测装置的，由城乡建设行政主管部门责令限期改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808081713927d1017186f7e16d6192 := inBand 500000 2000000
theorem rule_ff808081713927d1017186f7e16d6192 (fen : Nat) :
    fine_ff808081713927d1017186f7e16d6192 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808081713927d1017186f7e16d6192 499999, fine_ff808081713927d1017186f7e16d6192 500000, fine_ff808081713927d1017186f7e16d6192 2000000, fine_ff808081713927d1017186f7e16d6192 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文
第三十条　房地产开发企业应当在商品房买卖合同签订的同时，通过网签备案系统向房屋行政主管部门备案。
当事人协议变更、解除商品房买卖合同的，应当自变更、解除之日起三十日内持原备案的合同共同向房屋行政主管部门办理变更、解除备案，房屋行政主管部门应当在十五个工作日内依法办结相关手续。
期限余量 · 「自变更、解除之日起三十日内」
-/
def left_4028abcc612777930161284844170754 := remaining .day 30
theorem rule_4028abcc612777930161284844170754 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284844170754 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284844170754 .day 29, left_4028abcc612777930161284844170754 .day 30, left_4028abcc612777930161284844170754 .day 31, left_4028abcc612777930161284844170754 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文
第二十七条　综合行政执法部门应当与有关行政管理部门通过政务信息共享平台实现城市管理信息互通和共享，除因涉密原因外，下列信息应当及时共享：
（一）涉及行政执法、日常监督管理的政策文件等；
（二）行政许可、行政备案、行政确认、行政处罚、行政强制以及必要的日常监督管理数据、投诉举报转送处理情况等信息；
（三）其他需要共享的信息。
涉及行政许可、行政备案、行政确认、行政处罚、行政强制等信息的，应当自法律文书作出之日起五个工作日内实现共享。
期限余量 · 「自法律文书作出之日起五个工作日内」
-/
def left_ff8081818c24da9e018cafa18f8e2b6d := remaining .workday 5
theorem rule_ff8081818c24da9e018cafa18f8e2b6d (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018cafa18f8e2b6d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24da9e018cafa18f8e2b6d .workday 4, left_ff8081818c24da9e018cafa18f8e2b6d .workday 5, left_ff8081818c24da9e018cafa18f8e2b6d .workday 6, left_ff8081818c24da9e018cafa18f8e2b6d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文
第四十四条　 
建立投诉举报制度。城市园林绿化行政主管部门、城管执法部门应当自接到投诉举报之日起七日内，按照各自职责查处违反城市园林绿化的行为，并将处理情况反馈投诉举报人。
期限余量 · 「自接到投诉举报之日起七日内」
-/
def left_ff8080816eb1afb8016ebfdf60d35f66 := remaining .day 7
theorem rule_ff8080816eb1afb8016ebfdf60d35f66 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfdf60d35f66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816eb1afb8016ebfdf60d35f66 .day 6, left_ff8080816eb1afb8016ebfdf60d35f66 .day 7, left_ff8080816eb1afb8016ebfdf60d35f66 .day 8, left_ff8080816eb1afb8016ebfdf60d35f66 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文
第五十五条　违反本条例第三十二条规定，开垦、填埋湿地或者在湿地内采石、采砂、取土的，由林业部门责令恢复原状或者采取补救措施，处每平方米五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127e06f401f5a := inBand 50000 200000
theorem rule_4028abcc61277793016127e06f401f5a (fen : Nat) :
    fine_4028abcc61277793016127e06f401f5a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016127e06f401f5a 49999, fine_4028abcc61277793016127e06f401f5a 50000, fine_4028abcc61277793016127e06f401f5a 200000, fine_4028abcc61277793016127e06f401f5a 200001) =
    (false, true, true, false) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文
第十五条　排水设施竣工后，建设单位应当依法组织竣工验收；竣工验收合格的，方可交付使用。建设单位应当自竣工验收合格之日起十五日内，将竣工图纸、竣工测绘、检测报告、竣工验收报告等相关材料报排水主管部门备案。
排水设施验收合格应当符合下列条件：
（一）按照批准的文件和图纸建设；
（二）符合相关标准和技术规范；
（三）排水设施功能完好；
（四）排水管道视频检测资料齐全；
（五）竣工资料齐全。
排水设施验收不合格的，建设单位应当组织返修或者重建。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff808181927f0e7b0195130c76c01d21 := remaining .day 15
theorem rule_ff808181927f0e7b0195130c76c01d21 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0195130c76c01d21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0195130c76c01d21 .day 14, left_ff808181927f0e7b0195130c76c01d21 .day 15, left_ff808181927f0e7b0195130c76c01d21 .day 16, left_ff808181927f0e7b0195130c76c01d21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文
第五十三条　任何单位和个人发现学前教育活动中的违法行为，有权向教育行政部门投诉或者举报，教育行政部门应当自接到投诉、举报之日起七日内将处理情况反馈投诉、举报人。
期限余量 · 「自接到投诉、举报之日起七日内」
-/
def left_ff8080816eb1afb8016ebb4d2a1f03c5 := remaining .day 7
theorem rule_ff8080816eb1afb8016ebb4d2a1f03c5 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb4d2a1f03c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816eb1afb8016ebb4d2a1f03c5 .day 6, left_ff8080816eb1afb8016ebb4d2a1f03c5 .day 7, left_ff8080816eb1afb8016ebb4d2a1f03c5 .day 8, left_ff8080816eb1afb8016ebb4d2a1f03c5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文
第六十二条　生产经营单位委托或者雇用未取得相应作业资格的人员从事建筑外墙粉刷、喷涂、清洁以及安装等高处作业的，由负有安全生产监督管理职责的部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081818e750bc6018f04c15ddb5469 := inBand 2000000 5000000
theorem rule_ff8081818e750bc6018f04c15ddb5469 (fen : Nat) :
    fine_ff8081818e750bc6018f04c15ddb5469 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081818e750bc6018f04c15ddb5469 1999999, fine_ff8081818e750bc6018f04c15ddb5469 2000000, fine_ff8081818e750bc6018f04c15ddb5469 5000000, fine_ff8081818e750bc6018f04c15ddb5469 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文
第四十九条　对严重侵害妇女权益的行为，有关部门、单位不予处理或者处理不当的，市、区（市）人民政府负责妇女工作的机构可以向有关部门发出督促处理建议书。有关部门应当自接到督促处理建议书之日起三十日内依法处理并作出答复。逾期不处理也不答复的，市、区（市）人民政府负责妇女工作的机构可以建议主管机关责令其改正，并可以建议主管机关对直接负责的主管人员和其他直接责任人员给予处分。
期限余量 · 「自接到督促处理建议书之日起三十日内」
-/
def left_4028abcc61277793016127d6012c1503 := remaining .day 30
theorem rule_4028abcc61277793016127d6012c1503 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d6012c1503 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d6012c1503 .day 29, left_4028abcc61277793016127d6012c1503 .day 30, left_4028abcc61277793016127d6012c1503 .day 31, left_4028abcc61277793016127d6012c1503 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文
第二十八条　民办学校应当建立和完善申诉处理制度。对教职工和学生的申诉，民办学校应当自受理之日起十日内予以答复。
期限余量 · 「自受理之日起十日内」
-/
def left_ff8080816eb1afb8016ebfceddf05bce := remaining .day 10
theorem rule_ff8080816eb1afb8016ebfceddf05bce (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfceddf05bce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ebfceddf05bce .day 9, left_ff8080816eb1afb8016ebfceddf05bce .day 10, left_ff8080816eb1afb8016ebfceddf05bce .day 11, left_ff8080816eb1afb8016ebfceddf05bce .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市实施《中华人民共和国消防法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880c19a3a40
原文
第二十七条　单位违反本规定,公安消防机构除对单位依法处罚外,并对其直接负责的主管人员或有关责任人员处警告或五百元以上五千元以下罚款;构成犯罪的,依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612880c19a3a40 := inBand 50000 500000
theorem rule_4028abcc6127779301612880c19a3a40 (fen : Nat) :
    fine_4028abcc6127779301612880c19a3a40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc6127779301612880c19a3a40 49999, fine_4028abcc6127779301612880c19a3a40 50000, fine_4028abcc6127779301612880c19a3a40 500000, fine_4028abcc6127779301612880c19a3a40 500001) =
    (false, true, true, false) := by decide

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文
第七条　零售烟草制品,应当向所在区（市）烟草专卖行政主管部门提出申请。烟草专卖行政主管部门应当自受理申请之日起七日内,作出准予许可或者不准予许可的书面决定。
烟草专卖零售点应当合理布局,其具体设置标准由区（市）烟草专卖行政主管部门确定。
期限余量 · 「自受理申请之日起七日内」
-/
def left_4028abcc612777930161284a19520904 := remaining .day 7
theorem rule_4028abcc612777930161284a19520904 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284a19520904 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161284a19520904 .day 6, left_4028abcc612777930161284a19520904 .day 7, left_4028abcc612777930161284a19520904 .day 8, left_4028abcc612777930161284a19520904 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文
第二十一条　列入年度审计项目计划的建设项目，其项目主管部门和参建单位应当按照审计机关的要求，提供所需资料；在建设项目竣工验收后九十日内，向审计机关提请竣工决算审计。
审计机关应当自实施审计之日起九十日内完成竣工决算审计，因特殊情况确需延长审计期限的，应当报经审计项目计划下达机关批准。
期限余量 · 「自实施审计之日起九十日内」
-/
def left_2c90e5ba6200715a0163fbe05dab703d := remaining .day 90
theorem rule_2c90e5ba6200715a0163fbe05dab703d (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a0163fbe05dab703d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_2c90e5ba6200715a0163fbe05dab703d .day 89, left_2c90e5ba6200715a0163fbe05dab703d .day 90, left_2c90e5ba6200715a0163fbe05dab703d .day 91, left_2c90e5ba6200715a0163fbe05dab703d .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文
第十三条　有下列情形之一的，巡游车车辆经营权由市交通运输主管部门收回：
  （一）违反规定转让车辆经营权的；
（二）自取得车辆经营权之日起一百八十日内无正当理由未按照规定营运的；
（三）擅自停止营运连续一百八十日以上的；
（四）与该经营权相对应车辆的道路运输证被吊销的；
（五）车辆经营权使用期限届满未申请延续或者未被准予延续的。
期限余量 · 「自取得车辆经营权之日起一百八十日内」
-/
def left_ff8081817d4c44fc017d54b1ea92185d := remaining .day 180
theorem rule_ff8081817d4c44fc017d54b1ea92185d (used : Nat) :
    (∃ r : Int, left_ff8081817d4c44fc017d54b1ea92185d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (left_ff8081817d4c44fc017d54b1ea92185d .day 179, left_ff8081817d4c44fc017d54b1ea92185d .day 180, left_ff8081817d4c44fc017d54b1ea92185d .day 181, left_ff8081817d4c44fc017d54b1ea92185d .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文
第五十一条　违反本条例第十三条、第十五条规定在风景区内进行建设活动的，由风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def fine_2c90e5bb64fa831301655646b46f0522 := inBand 50000000 100000000
theorem rule_2c90e5bb64fa831301655646b46f0522 (fen : Nat) :
    fine_2c90e5bb64fa831301655646b46f0522 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_2c90e5bb64fa831301655646b46f0522 49999999, fine_2c90e5bb64fa831301655646b46f0522 50000000, fine_2c90e5bb64fa831301655646b46f0522 100000000, fine_2c90e5bb64fa831301655646b46f0522 100000001) =
    (false, true, true, false) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文
第十七条　主要街道和重点区域建筑物的未封闭阳台、窗外、门外、屋顶、平台不得放置、悬挂有碍市容的物品。
禁止在道路、广场等公共场所晾晒有碍市容的物品。
违反第一款、第二款规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54ab801a023556b0d5724 := inBand 10000 50000
theorem rule_ff8081819ff54ab801a023556b0d5724 (fen : Nat) :
    fine_ff8081819ff54ab801a023556b0d5724 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a023556b0d5724 9999, fine_ff8081819ff54ab801a023556b0d5724 10000, fine_ff8081819ff54ab801a023556b0d5724 50000, fine_ff8081819ff54ab801a023556b0d5724 50001) =
    (false, true, true, false) := by decide

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文
第二十四条　违反本条例规定，以其他原料替代建筑废弃物生产再生产品的，由市、县级市住房城乡建设主管部门责令限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a023539c5f56fe := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a023539c5f56fe (fen : Nat) :
    fine_ff8081819ff54ab801a023539c5f56fe fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a023539c5f56fe 1999999, fine_ff8081819ff54ab801a023539c5f56fe 2000000, fine_ff8081819ff54ab801a023539c5f56fe 10000000, fine_ff8081819ff54ab801a023539c5f56fe 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文
第四十一条　违反本条例第十四条规定的，由区（市）房屋行政主管部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc61277793016127e0e1811fbc := inBand 500000 2000000
theorem rule_4028abcc61277793016127e0e1811fbc (fen : Nat) :
    fine_4028abcc61277793016127e0e1811fbc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127e0e1811fbc 499999, fine_4028abcc61277793016127e0e1811fbc 500000, fine_4028abcc61277793016127e0e1811fbc 2000000, fine_4028abcc61277793016127e0e1811fbc 2000001) =
    (false, true, true, false) := by decide

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文
第十五条　禁止吸烟场所的经营者或者管理者违反本条例第七条、第八条规定的，由控制吸烟监督管理部门责令限期改正，给予警告；逾期不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
违反本条例规定，在禁止吸烟场所吸烟不听劝阻的，由控制吸烟监督管理部门责令改正，处二百元的罚款。
违反本条例其他规定，法律、法规已有行政处罚规定的，从其规定。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127ebe5092b95 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127ebe5092b95 (fen : Nat) :
    fine_4028abcc61277793016127ebe5092b95 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127ebe5092b95 999999, fine_4028abcc61277793016127ebe5092b95 1000000, fine_4028abcc61277793016127ebe5092b95 3000000, fine_4028abcc61277793016127ebe5092b95 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文
第二十三条　海洋主管部门及其执法人员在履行监督检查职责时，有权采取下列措施：
（一）进入无居民海岛进行现场检查或者勘查；
（二）要求被检查单位或者个人提供与海岛利用有关的文件和资料；
（三）要求被检查单位或者个人就海岛利用的有关问题作出说明。
海洋主管部门在监督检查中，发现违法行为应当由其他部门依法处理的，应当自发现违法行为之日起十日内移送有关部门处理。
期限余量 · 「自发现违法行为之日起十日内」
-/
def left_ff8080816eb1afb8016ebb313a057d3a := remaining .day 10
theorem rule_ff8080816eb1afb8016ebb313a057d3a (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb313a057d3a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ebb313a057d3a .day 9, left_ff8080816eb1afb8016ebb313a057d3a .day 10, left_ff8080816eb1afb8016ebb313a057d3a .day 11, left_ff8080816eb1afb8016ebb313a057d3a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文
第三十七条　违反本条例规定，擅自采集、运输重大动物疫病病料的，由动物卫生监督机构给予警告，监督销毁相关病料，可以并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127f3e9a633f0 := inBand 200000 500000
theorem rule_4028abcc61277793016127f3e9a633f0 (fen : Nat) :
    fine_4028abcc61277793016127f3e9a633f0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc61277793016127f3e9a633f0 199999, fine_4028abcc61277793016127f3e9a633f0 200000, fine_4028abcc61277793016127f3e9a633f0 500000, fine_4028abcc61277793016127f3e9a633f0 500001) =
    (false, true, true, false) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文
第十一条　道路运输管理机构应当自受理申请之日起十五日内作出行政许可决定。准予许可的，应当在十日内向被许可人颁发许可证；不予许可的，应当书面告知申请人并说明理由。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_ff8080816eb1afb8016ebb4234b5013f := remaining .day 15
theorem rule_ff8080816eb1afb8016ebb4234b5013f (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb4234b5013f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ebb4234b5013f .day 14, left_ff8080816eb1afb8016ebb4234b5013f .day 15, left_ff8080816eb1afb8016ebb4234b5013f .day 16, left_ff8080816eb1afb8016ebb4234b5013f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文
第四十二条　有下列行为之一的,由档案行政管理部门给予警告,对单位可以并处一万元以上十万元以下罚款,对个人可以并处五百元以上一千元以下罚款:
(一)擅自转让档案的;
(二)擅自出卖档案的;
(三)倒卖档案牟利的;
(四)将档案赠送给境外组织或个人的。
以上行为有违法所得的,没收违法所得,并可依法处置所出卖或者赠送的档案。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebaf8ddf272c4 := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016ebaf8ddf272c4 (fen : Nat) :
    fine_ff8080816eb1afb8016ebaf8ddf272c4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebaf8ddf272c4 999999, fine_ff8080816eb1afb8016ebaf8ddf272c4 1000000, fine_ff8080816eb1afb8016ebaf8ddf272c4 10000000, fine_ff8080816eb1afb8016ebaf8ddf272c4 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文
第四十条　违反本条例规定，建设单位未按照规定安装用能分项计量装置、节能监测系统、用热分户计量装置或者配置太阳能热水系统的，由建设主管部门责令改正，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff8081817f245c9f017f24c090190850 := inBand 10000000 30000000
theorem rule_ff8081817f245c9f017f24c090190850 (fen : Nat) :
    fine_ff8081817f245c9f017f24c090190850 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081817f245c9f017f24c090190850 9999999, fine_ff8081817f245c9f017f24c090190850 10000000, fine_ff8081817f245c9f017f24c090190850 30000000, fine_ff8081817f245c9f017f24c090190850 30000001) =
    (false, true, true, false) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文
第四十三条　河道主管机关应当自收到河道采砂申请之日起二十日内作出是否准予许可的决定。符合规定的，发给河道采砂许可证；不符合规定的，应当说明理由。
河道主管机关应当定期将河道采砂许可证发放情况向社会公告。
期限余量 · 「自收到河道采砂申请之日起二十日内」
-/
def left_ff8081819ff541ea01a0235260065cfa := remaining .day 20
theorem rule_ff8081819ff541ea01a0235260065cfa (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0235260065cfa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff541ea01a0235260065cfa .day 19, left_ff8081819ff541ea01a0235260065cfa .day 20, left_ff8081819ff541ea01a0235260065cfa .day 21, left_ff8081819ff541ea01a0235260065cfa .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文
第四十三条　违反本条例规定，在浮山和太平山公园内吸烟、野炊的，由浮山和太平山公园管理机构予以劝阻；不听劝阻的，由园林和林业主管部门处一百元以上五百元以下罚款。
实施前款行为违反森林防火规定的，依照有关规定处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819aedd63e019b3558620a0742 := inBand 10000 50000
theorem rule_ff8081819aedd63e019b3558620a0742 (fen : Nat) :
    fine_ff8081819aedd63e019b3558620a0742 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819aedd63e019b3558620a0742 9999, fine_ff8081819aedd63e019b3558620a0742 10000, fine_ff8081819aedd63e019b3558620a0742 50000, fine_ff8081819aedd63e019b3558620a0742 50001) =
    (false, true, true, false) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文
第五十一条　对违反海岸带保护与利用管理的行为，任何组织和个人有权进行投诉举报。
行使海岸带管理职权的部门应当自接到投诉举报之日起三日内进行核查并及时处理。核查处理情况应当及时反馈投诉举报人。不得泄露投诉举报人的身份信息。
期限余量 · 「自接到投诉举报之日起三日内」
-/
def left_ff8080816fbc57c10170370813b04ebe := remaining .day 3
theorem rule_ff8080816fbc57c10170370813b04ebe (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170370813b04ebe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8080816fbc57c10170370813b04ebe .day 2, left_ff8080816fbc57c10170370813b04ebe .day 3, left_ff8080816fbc57c10170370813b04ebe .day 4, left_ff8080816fbc57c10170370813b04ebe .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文
第十九条　渔业行政主管部门应当自收到捕捞许可申请之日起二十日内,依照审批权限作出决定。对作出不予批准决定的,应当书面向申请人说明理由。
期限余量 · 「自收到捕捞许可申请之日起二十日内」
-/
def left_ff808081713927d101718712cef762b2 := remaining .day 20
theorem rule_ff808081713927d101718712cef762b2 (used : Nat) :
    (∃ r : Int, left_ff808081713927d101718712cef762b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081713927d101718712cef762b2 .day 19, left_ff808081713927d101718712cef762b2 .day 20, left_ff808081713927d101718712cef762b2 .day 21, left_ff808081713927d101718712cef762b2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文
第三十七条　违反本条例第二十二条第一款、第二款规定的，由渔业行政主管部门责令改正，处二万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款，并责令停产停业整顿。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081817f20f69f017f24ca98523f64 := inBand 2000000 5000000
theorem rule_ff8081817f20f69f017f24ca98523f64 (fen : Nat) :
    fine_ff8081817f20f69f017f24ca98523f64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817f20f69f017f24ca98523f64 1999999, fine_ff8081817f20f69f017f24ca98523f64 2000000, fine_ff8081817f20f69f017f24ca98523f64 5000000, fine_ff8081817f20f69f017f24ca98523f64 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文
第三十七条　违反本规定，未清除其用海范围内的生活垃圾和其他废弃物的，由海洋与渔业主管部门责令改正；拒不改正的，处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def fine_ff8081819ff541ea01a02351616d5ceb := inBand 100000 3000000
theorem rule_ff8081819ff541ea01a02351616d5ceb (fen : Nat) :
    fine_ff8081819ff541ea01a02351616d5ceb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a02351616d5ceb 99999, fine_ff8081819ff541ea01a02351616d5ceb 100000, fine_ff8081819ff541ea01a02351616d5ceb 3000000, fine_ff8081819ff541ea01a02351616d5ceb 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文
第二十六条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询之日起五个工作日内予以答复。
期限余量 · 「自收到查询之日起五个工作日内」
-/
def left_ff8081817f245c9f017f24c28914086c := remaining .workday 5
theorem rule_ff8081817f245c9f017f24c28914086c (used : Nat) :
    (∃ r : Int, left_ff8081817f245c9f017f24c28914086c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817f245c9f017f24c28914086c .workday 4, left_ff8081817f245c9f017f24c28914086c .workday 5, left_ff8081817f245c9f017f24c28914086c .workday 6, left_ff8081817f245c9f017f24c28914086c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文
第三十六条　业主委员会应当自选举产生之日起三十日内，向街道办事处（镇人民政府）备案。街道办事处（镇人民政府）应当出具备案证明，并将相关信息推送区（市）物业主管部门，由区（市）物业主管部门出具印章刻制证明。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff808181927f12760192c2826b356bb5 := remaining .day 30
theorem rule_ff808181927f12760192c2826b356bb5 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192c2826b356bb5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760192c2826b356bb5 .day 29, left_ff808181927f12760192c2826b356bb5 .day 30, left_ff808181927f12760192c2826b356bb5 .day 31, left_ff808181927f12760192c2826b356bb5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文
第二十六条　违反本条例第二十三条规定，未明示屠宰厂名称和畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）的，由市场监督管理部门责令改正，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb28fdf87b5e := inBand 20000 50000
theorem rule_ff8080816eb1afb8016ebb28fdf87b5e (fen : Nat) :
    fine_ff8080816eb1afb8016ebb28fdf87b5e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb28fdf87b5e 19999, fine_ff8080816eb1afb8016ebb28fdf87b5e 20000, fine_ff8080816eb1afb8016ebb28fdf87b5e 50000, fine_ff8080816eb1afb8016ebb28fdf87b5e 50001) =
    (false, true, true, false) := by decide

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文
第八条　禁止在公共场所焚烧、抛撒丧葬祭奠物品。违反规定的，按照下列规定处理：
（一）在森林、林地焚烧或者抛撒丧葬祭奠物品的，由园林和林业行政主管部门责令停止违法行为，处二百元以上一千元以下罚款；森林防火期内在森林、林地焚烧丧葬祭奠物品的，由园林和林业行政主管部门按照森林防火相关法律法规处罚；
（二）在殡仪馆、公墓和怀念堂等殡葬场所焚烧或者抛撒丧葬祭奠物品的，由民政部门责令停止违法行为，处二百元以上一千元以下罚款；
（三）在城市绿地抛撒丧葬祭奠物品的，按照相对集中行政处罚权的规定，由城市管理部门责令停止违法行为，处二百元以上一千元以下罚款；情节严重的，处二千元以上一万元以下罚款；
（四）在城市绿地焚烧丧葬祭奠物品的，按照相对集中行政处罚权的规定，由城市管理部门处一千元以上五千元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（五）在行驶的机动车内向车外抛撒丧葬祭奠物品的，由公安机关交通管理部门责令停止违法行为，按照道路交通安全法律法规予以处罚；
（六）在城市道路、广场、居民区以及其他公共场所焚烧或者抛撒丧葬祭奠物品的，由城市管理部门责令停止违法行为，处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081752b7d43017617003a1b4059 := inBand 1000000 5000000
theorem rule_ff808081752b7d43017617003a1b4059 (fen : Nat) :
    fine_ff808081752b7d43017617003a1b4059 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d43017617003a1b4059 999999, fine_ff808081752b7d43017617003a1b4059 1000000, fine_ff808081752b7d43017617003a1b4059 5000000, fine_ff808081752b7d43017617003a1b4059 5000001) =
    (false, true, true, false) := by decide

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文
第十一条　违反本规定第二条、第三条第一款、第五条第二款规定，在禁止燃放烟花爆竹的区域、场所燃放烟花爆竹，或者燃放拉炮、摔炮、砸炮以及其他危险性较大的烟花爆竹的，由公安机关责令停止燃放，处三百元以上五百元以下罚款；在重污染天气期间违法燃放烟花爆竹的，处五百元罚款。
重污染天气由市人民政府依据生态环境、气象部门的预警报告确定并向社会发布。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def fine_2c90e5ba6a291d8f016e1045dd8b07b3 := inBand 30000 50000
theorem rule_2c90e5ba6a291d8f016e1045dd8b07b3 (fen : Nat) :
    fine_2c90e5ba6a291d8f016e1045dd8b07b3 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016e1045dd8b07b3 29999, fine_2c90e5ba6a291d8f016e1045dd8b07b3 30000, fine_2c90e5ba6a291d8f016e1045dd8b07b3 50000, fine_2c90e5ba6a291d8f016e1045dd8b07b3 50001) =
    (false, true, true, false) := by decide

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文
第三十一条　捐赠人有权向接受捐赠的红十字会查询、复制其捐赠财产管理、使用的有关资料，红十字会应当在收到要求之日起二十个工作日内如实提供有关资料。
市、区（市）红十字会对按照捐赠协议接受的捐赠财产，应当及时主动向捐赠人反馈管理、使用情况。
接受捐赠的红十字会违反募捐方案、捐赠人意愿或者捐赠协议约定随意处分捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向政府有关部门投诉、举报或者依法向人民法院提起诉讼。
期限余量 · 「二十个工作日内」
-/
def left_ff8081819aedd759019b355bf14e2f8f := remaining .workday 20
theorem rule_ff8081819aedd759019b355bf14e2f8f (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b355bf14e2f8f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819aedd759019b355bf14e2f8f .workday 19, left_ff8081819aedd759019b355bf14e2f8f .workday 20, left_ff8081819aedd759019b355bf14e2f8f .workday 21, left_ff8081819aedd759019b355bf14e2f8f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文
第五十六条　违反本条例第三十四条、第三十五条第二款规定的，由教育、人力资源社会保障部门责令限期改正；情节严重的，处三万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127e0462b1f35 := inBand 3000000 10000000
theorem rule_4028abcc61277793016127e0462b1f35 (fen : Nat) :
    fine_4028abcc61277793016127e0462b1f35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127e0462b1f35 2999999, fine_4028abcc61277793016127e0462b1f35 3000000, fine_4028abcc61277793016127e0462b1f35 10000000, fine_4028abcc61277793016127e0462b1f35 10000001) =
    (false, true, true, false) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文
第五十七条　市人民政府胶州湾保护委员会应当组织市相关管理部门建立胶州湾保护信息公开平台，除依法不得公开的内容外，将以下信息自形成或者批准之日起二十日内向社会公开：
（一）经依法批准的国土空间规划、胶州湾保护控制线等；
（二）相关管理部门依法发布的环境质量公报、通报和监测信息；
（三）涉及胶州湾的行政许可的条件、程序和作出的许可决定等信息；
（四）胶州湾保护、管理的监督检查情况以及处理结果；
（五）其他依照法律、法规和国家有关规定应当主动公开或者公布的信息。
前款第一项所列事项和胶州湾生态补偿制度等重要制度以及重大项目建设等涉及胶州湾保护的重大事项，应当采取论证会、听证会或者其他方式征求专家和公众意见。
期限余量 · 「自形成或者批准之日起二十日内」
-/
def left_ff8081819ff54ab801a02354862c571c := remaining .day 20
theorem rule_ff8081819ff54ab801a02354862c571c (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a02354862c571c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a02354862c571c .day 19, left_ff8081819ff54ab801a02354862c571c .day 20, left_ff8081819ff54ab801a02354862c571c .day 21, left_ff8081819ff54ab801a02354862c571c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文
第五十五条　违反本条例第三十条第一款、第二款规定设置广告设施、商业网点的，由轨道交通运输管理机构责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5b964fa7f8c0165564c2da6057f := inBand 1000000 3000000
theorem rule_2c90e5b964fa7f8c0165564c2da6057f (fen : Nat) :
    fine_2c90e5b964fa7f8c0165564c2da6057f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b964fa7f8c0165564c2da6057f 999999, fine_2c90e5b964fa7f8c0165564c2da6057f 1000000, fine_2c90e5b964fa7f8c0165564c2da6057f 3000000, fine_2c90e5b964fa7f8c0165564c2da6057f 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文
第三十七条　违反本条例第十六条第二款规定，施工单位未根据查处机关处理决定停止城市、镇规划区内违法建设施工的，由综合行政执法部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181869cda400186a11f38c972aa := inBand 500000 3000000
theorem rule_ff808181869cda400186a11f38c972aa (fen : Nat) :
    fine_ff808181869cda400186a11f38c972aa fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181869cda400186a11f38c972aa 499999, fine_ff808181869cda400186a11f38c972aa 500000, fine_ff808181869cda400186a11f38c972aa 3000000, fine_ff808181869cda400186a11f38c972aa 3000001) =
    (false, true, true, false) := by decide

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文
第十条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知之日起三日内」
-/
def left_4028abcc61277793016128516c541127 := remaining .day 3
theorem rule_4028abcc61277793016128516c541127 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128516c541127 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016128516c541127 .day 2, left_4028abcc61277793016128516c541127 .day 3, left_4028abcc61277793016128516c541127 .day 4, left_4028abcc61277793016128516c541127 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文
第四十三条　违反本条例规定，在饮用水水源保护区内从事围网养殖、网箱养殖、投饵养殖的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081817cbae136017ccb26472b517a := inBand 2000000 10000000
theorem rule_ff8081817cbae136017ccb26472b517a (fen : Nat) :
    fine_ff8081817cbae136017ccb26472b517a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817cbae136017ccb26472b517a 1999999, fine_ff8081817cbae136017ccb26472b517a 2000000, fine_ff8081817cbae136017ccb26472b517a 10000000, fine_ff8081817cbae136017ccb26472b517a 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
