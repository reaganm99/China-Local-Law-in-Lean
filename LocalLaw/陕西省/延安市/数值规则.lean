import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第十一条　公安机关应当自收到养犬登记申请之日起七个工作日内，对符合条件的，予以注册登记，发放犬只登记证和识别标识。
登记证、识别标识损毁或者遗失的，养犬人、养犬单位应当在十五日内申请补办。补办费用由养犬人、养犬单位承担。
期限余量 · 「自收到养犬登记申请之日起七个工作日内」
-/
def left_ff8081818f19d70e018f80b5d9df4865 := remaining .workday 7
theorem rule_ff8081818f19d70e018f80b5d9df4865 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f80b5d9df4865 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818f19d70e018f80b5d9df4865 .workday 6, left_ff8081818f19d70e018f80b5d9df4865 .workday 7, left_ff8081818f19d70e018f80b5d9df4865 .workday 8, left_ff8081818f19d70e018f80b5d9df4865 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第二十八条　供水单位违反本条例第十八条第一项规定，农村饮用水供水水质不符合国家规定标准的，由市、县（市、区）水行政主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a16145df80043f := inBand 2000000 20000000
theorem rule_ff808181a1440bbc01a16145df80043f (fen : Nat) :
    fine_ff808181a1440bbc01a16145df80043f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a1440bbc01a16145df80043f 1999999, fine_ff808181a1440bbc01a16145df80043f 2000000, fine_ff808181a1440bbc01a16145df80043f 20000000, fine_ff808181a1440bbc01a16145df80043f 20000001) =
    (false, true, true, false) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文
第七十二条　违反本条例第五十二条规定的，由市容市貌主管部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819fad31e2019fd67114ea38de := inBand 100000 500000
theorem rule_ff8081819fad31e2019fd67114ea38de (fen : Nat) :
    fine_ff8081819fad31e2019fd67114ea38de fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819fad31e2019fd67114ea38de 99999, fine_ff8081819fad31e2019fd67114ea38de 100000, fine_ff8081819fad31e2019fd67114ea38de 500000, fine_ff8081819fad31e2019fd67114ea38de 500001) =
    (false, true, true, false) := by decide

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文
第四十九条　违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县级人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819fad31e2019fd670eb9138db := inBand 1000000 10000000
theorem rule_ff8081819fad31e2019fd670eb9138db (fen : Nat) :
    fine_ff8081819fad31e2019fd670eb9138db fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819fad31e2019fd670eb9138db 999999, fine_ff8081819fad31e2019fd670eb9138db 1000000, fine_ff8081819fad31e2019fd670eb9138db 10000000, fine_ff8081819fad31e2019fd670eb9138db 10000001) =
    (false, true, true, false) := by decide

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文
第二十六条　违反本条例第十七条第五项规定，在宝塔山禁飞区实施无人驾驶航空器飞行的，由公安机关责令停止飞行，可以处五百元以下的罚款；情节严重的，没收实施违规飞行的无人驾驶航空器，并处一千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例二十条规定，歪曲、丑化、亵渎、否定宝塔所承载的革命历史文化的，依法承担民事责任；构成违反治安管理行为的，由公安机关给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本条例规定的其他行为，依照《中华人民共和国文物保护法》及相关法律、法规的规定处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181927f093101943ac790ef4cb0 := inBand 100000 1000000
theorem rule_ff808181927f093101943ac790ef4cb0 (fen : Nat) :
    fine_ff808181927f093101943ac790ef4cb0 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f093101943ac790ef4cb0 99999, fine_ff808181927f093101943ac790ef4cb0 100000, fine_ff808181927f093101943ac790ef4cb0 1000000, fine_ff808181927f093101943ac790ef4cb0 1000001) =
    (false, true, true, false) := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文
第十四条　延安革命纪念地管理机构、县（市、区）文物主管部门应当自革命旧址列入保护名录之日起三日内书面通知所有人或者使用人。自通知之日起，所有人或者使用人不得擅自改变革命旧址原貌。
期限余量 · 「自革命旧址列入保护名录之日起三日内」
-/
def left_ff808081752b7d4301760984b8263b7b := remaining .day 3
theorem rule_ff808081752b7d4301760984b8263b7b (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301760984b8263b7b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081752b7d4301760984b8263b7b .day 2, left_ff808081752b7d4301760984b8263b7b .day 3, left_ff808081752b7d4301760984b8263b7b .day 4, left_ff808081752b7d4301760984b8263b7b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文
第三十六条　违反本条例第二十六条第三款规定，未按照规定事先报告或者采取应急处理措施的，由城镇排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819fad3f6e019fd6714bc5357d := inBand 10000000 50000000
theorem rule_ff8081819fad3f6e019fd6714bc5357d (fen : Nat) :
    fine_ff8081819fad3f6e019fd6714bc5357d fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd6714bc5357d 9999999, fine_ff8081819fad3f6e019fd6714bc5357d 10000000, fine_ff8081819fad3f6e019fd6714bc5357d 50000000, fine_ff8081819fad3f6e019fd6714bc5357d 50000001) =
    (false, true, true, false) := by decide

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文
第四十三条　违反本条例规定，在城市的建（构）筑物、公共设施、路面和树木等处刻画、涂写、喷涂等影响市容的行为，未经批准张贴、悬挂宣传品的，由城市管理部门责令限期清除，并处一百元以上五百元以下罚款；违反规定刻画、涂写、喷涂、张贴的非法广告，内容涉及伪造证件、印章、票据等违法行为，构成违反治安管理行为的，由城市管理部门移交公安机关依法处理。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819fad4019019fd67133c34c03 := inBand 10000 50000
theorem rule_ff8081819fad4019019fd67133c34c03 (fen : Nat) :
    fine_ff8081819fad4019019fd67133c34c03 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819fad4019019fd67133c34c03 9999, fine_ff8081819fad4019019fd67133c34c03 10000, fine_ff8081819fad4019019fd67133c34c03 50000, fine_ff8081819fad4019019fd67133c34c03 50001) =
    (false, true, true, false) := by decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文
第四十一条　违反本条例第二十五条第二款规定，使用保鲜剂、防腐剂、着色剂、调香调味剂等添加剂、添加物或者使用对果品质量安全造成危害的非法方法和手段贮藏、加工果品的，由农业、市场监督管理部门依据各自职责，责令停止违法行为，对被污染的果品进行无害化处理，对不能进行无害化处理的监督销毁，没收违法所得，并处五千元以上二万元以下罚款；对消费者造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819aedd494019b21497aa361c1 := inBand 500000 2000000
theorem rule_ff8081819aedd494019b21497aa361c1 (fen : Nat) :
    fine_ff8081819aedd494019b21497aa361c1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819aedd494019b21497aa361c1 499999, fine_ff8081819aedd494019b21497aa361c1 500000, fine_ff8081819aedd494019b21497aa361c1 2000000, fine_ff8081819aedd494019b21497aa361c1 2000001) =
    (false, true, true, false) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第十四条　建设单位收到配套供热设施竣工报告后，应当组织设计、施工、监理等单位，并通知集中供热行政主管部门、所在区域的供热企业进行竣工验收。未经验收或者验收不合格的供热设施，不得投入使用。
建设单位应当自工程竣工验收合格之日起十五日内，将工程竣工验收报告报集中供热行政主管部门备案，并在三个月内向城市建设档案管理机构移交设施工程建设的全部资料。
建设行政主管部门发现建设单位在验收过程中有违反国家有关建设工程质量管理规定的，责令停止使用，重新组织验收。
期限余量 · 「自工程竣工验收合格之日起十五日内」
-/
def left_ff808181927f127601943ac6708b509c := remaining .day 15
theorem rule_ff808181927f127601943ac6708b509c (used : Nat) :
    (∃ r : Int, left_ff808181927f127601943ac6708b509c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601943ac6708b509c .day 14, left_ff808181927f127601943ac6708b509c .day 15, left_ff808181927f127601943ac6708b509c .day 16, left_ff808181927f127601943ac6708b509c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
