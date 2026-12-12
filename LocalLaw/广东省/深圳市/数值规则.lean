import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文
第十四条　建议、批评和意见应当自代表大会闭会之日起十五日内或者闭会期间自收到建议、批评和意见之日起十日内完成交办。
期限余量 · 「自代表大会闭会之日起十五日内」
-/
def left_4028abcc61277793016127e70a70262f := remaining .day 15
theorem rule_4028abcc61277793016127e70a70262f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e70a70262f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127e70a70262f .day 14, left_4028abcc61277793016127e70a70262f .day 15, left_4028abcc61277793016127e70a70262f .day 16, left_4028abcc61277793016127e70a70262f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文
第三十四条　决算经审查批准后，市人民政府财政部门应当自批准之日起二十日内向本级各部门批复决算，并将批复的部门决算抄报计划预算委员会。
期限余量 · 「自批准之日起二十日内」
-/
def left_2c90e5b96214c5010163968acb9b443f := remaining .day 20
theorem rule_2c90e5b96214c5010163968acb9b443f (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c5010163968acb9b443f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b96214c5010163968acb9b443f .day 19, left_2c90e5b96214c5010163968acb9b443f .day 20, left_2c90e5b96214c5010163968acb9b443f .day 21, left_2c90e5b96214c5010163968acb9b443f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文
第五条　代表议案应当在市人民代表大会闭会后三十日内由常务委员会交付市政府办理。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127f38a853387 := remaining .day 30
theorem rule_4028abcc61277793016127f38a853387 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f38a853387 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f38a853387 .day 29, left_4028abcc61277793016127f38a853387 .day 30, left_4028abcc61277793016127f38a853387 .day 31, left_4028abcc61277793016127f38a853387 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文
第三十六条　听证会主持人应当在听证会结束后五个工作日内，根据听证记录和合议记录形成听证报告，并将听证报告送交听证机构。
听证报告应当包括以下内容：
（一）听证会的时间、地点、参加人员；
（二）听证事项；
（三）主持人以及参加听证会的其他人员、陈述人；
（四）陈述人提出的主要事实、理由和意见；
（五）听证人对听证事项的意见。
期限余量 · 「五个工作日内」
-/
def left_4028abcc61277793016127e5484e2451 := remaining .workday 5
theorem rule_4028abcc61277793016127e5484e2451 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e5484e2451 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e5484e2451 .workday 4, left_4028abcc61277793016127e5484e2451 .workday 5, left_4028abcc61277793016127e5484e2451 .workday 6, left_4028abcc61277793016127e5484e2451 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文
第八条　代表因执行职务的需要，可以约见常务委员会组成人员和专门委员会、工作机构负责人。
代表要求约见常务委员会组成人员的，选联任工委应当在三日内作出安排；代表要求约见专门委员会、工作机构负责人的，选联任工委应当在二日内作出安排。
期限余量 · 「三日内」
-/
def left_4028abcc6127779301612848e23307e4 := remaining .day 3
theorem rule_4028abcc6127779301612848e23307e4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612848e23307e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612848e23307e4 .day 2, left_4028abcc6127779301612848e23307e4 .day 3, left_4028abcc6127779301612848e23307e4 .day 4, left_4028abcc6127779301612848e23307e4 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第三十二条　街道办事处受理后应当将受理材料报区主管部门审查。
区主管部门应当自收到或者受理住房保障申请之日起三十个工作日内，会同区公安、民政、社会保障、市场监管、税务等部门以及街道办事处，对申请人的申请和申报材料以及户籍、收入、财产和住房状况等进行审查。
审查可以采取查档取证、邻里访问、入户调查等方式。申请人及有关单位、组织和个人应当积极配合，如实提供有关情况。
期限余量 · 「自收到或者受理住房保障申请之日起三十个工作日内」
-/
def left_ff808081736ba74201740ac010fb527e := remaining .workday 30
theorem rule_ff808081736ba74201740ac010fb527e (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201740ac010fb527e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff808081736ba74201740ac010fb527e .workday 29, left_ff808081736ba74201740ac010fb527e .workday 30, left_ff808081736ba74201740ac010fb527e .workday 31, left_ff808081736ba74201740ac010fb527e .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文
第十五条　招标、拍卖等结束后三十日内，市政府应当根据有关招标、拍卖文件与确定的经营者签定特许经营协议，并颁发授权书。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127ef65662f37 := remaining .day 30
theorem rule_4028abcc61277793016127ef65662f37 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ef65662f37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ef65662f37 .day 29, left_4028abcc61277793016127ef65662f37 .day 30, left_4028abcc61277793016127ef65662f37 .day 31, left_4028abcc61277793016127ef65662f37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第十五条　养犬人遗失养犬登记证的，应当自遗失之日起三十日内，到原登记机构补办养犬登记证。
期限余量 · 「自遗失之日起三十日内」
-/
def left_2c90e5bb65c68cfd0167bb056d642661 := remaining .day 30
theorem rule_2c90e5bb65c68cfd0167bb056d642661 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167bb056d642661 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb65c68cfd0167bb056d642661 .day 29, left_2c90e5bb65c68cfd0167bb056d642661 .day 30, left_2c90e5bb65c68cfd0167bb056d642661 .day 31, left_2c90e5bb65c68cfd0167bb056d642661 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第六十七条　制定、修改或者废止深圳市法规的，应当自通过之日起十五日内报请广东省人民代表大会常务委员会批准。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081818d170a71018d5e754e337a8e := remaining .day 15
theorem rule_ff8081818d170a71018d5e754e337a8e (used : Nat) :
    (∃ r : Int, left_ff8081818d170a71018d5e754e337a8e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d170a71018d5e754e337a8e .day 14, left_ff8081818d170a71018d5e754e337a8e .day 15, left_ff8081818d170a71018d5e754e337a8e .day 16, left_ff8081818d170a71018d5e754e337a8e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第十三条　用人单位与员工的劳动关系依法解除或者终止的，支付周期不超过一个月的工资，用人单位应当自劳动关系解除或者终止之日起三个工作日内一次付清；支付周期超过一个月的工资，可以在约定的支付日期支付。
期限余量 · 「自劳动关系解除或者终止之日起三个工作日内」
-/
def left_ff8081819b697249019bc4885b332ea9 := remaining .workday 3
theorem rule_ff8081819b697249019bc4885b332ea9 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bc4885b332ea9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819b697249019bc4885b332ea9 .workday 2, left_ff8081819b697249019bc4885b332ea9 .workday 3, left_ff8081819b697249019bc4885b332ea9 .workday 4, left_ff8081819b697249019bc4885b332ea9 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第五十七条　学生人身伤害的赔偿，当事人可以协商解决或者向教育部门、人民调解组织申请调解。协商或者调解不成的，可以向人民法院提起诉讼；当事人也可以直接向人民法院提起诉讼。
当事人向教育部门申请调解的，教育部门应当受理，并自受理之日起二十日内提出调解意见。
期限余量 · 「自受理之日起二十日内」
-/
def left_4028abcc612777930161285562dc14c7 := remaining .day 20
theorem rule_4028abcc612777930161285562dc14c7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285562dc14c7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161285562dc14c7 .day 19, left_4028abcc612777930161285562dc14c7 .day 20, left_4028abcc612777930161285562dc14c7 .day 21, left_4028abcc612777930161285562dc14c7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第二十二条　生产经营单位委托安全生产中介服务机构提供安全生产管理服务的，仍应当承担本单位的安全生产管理责任。
生产经营单位应当自签订委托协议之日起十个工作日内将委托情况书面告知所在地的区应急管理部门。
委托进行安全生产管理服务的具体办法由市人民政府另行制定。
期限余量 · 「自签订委托协议之日起十个工作日内」
-/
def left_ff808081736bb19d017406027deb4eb1 := remaining .workday 10
theorem rule_ff808081736bb19d017406027deb4eb1 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017406027deb4eb1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736bb19d017406027deb4eb1 .workday 9, left_ff808081736bb19d017406027deb4eb1 .workday 10, left_ff808081736bb19d017406027deb4eb1 .workday 11, left_ff808081736bb19d017406027deb4eb1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文
第十一条　新设立的人民调解委员会应当自设立之日起十五个工作日内向所在地的区司法行政部门办理备案。办理备案时，应当提交下列资料：
（一）人民调解委员会名称及设立的相关文件；
（二）人民调解委员会委员的基本情况；
（三）办公地点和联系方式。
已经设立的人民调解委员会应当自本办法施行之日起三十个工作日内向所在地的区司法行政部门办理备案。
人民调解委员会决定聘任、解聘人民调解员以及设立、撤销调解工作室或者调解小组的，应当自作出决定之日起十五个工作日内将聘任、解聘人民调解员的基本情况和设立、撤销调解工作室或者调解小组的情况向所在地的区司法行政部门办理备案。
区司法行政部门办理备案后，应当于五个工作日内报市司法行政部门。市、区司法行政部门应当将备案情况定期通报同级人民法院。
期限余量 · 「自作出决定之日起十五个工作日内」
-/
def left_4028abcc61277793016127eebd682e8b := remaining .workday 15
theorem rule_4028abcc61277793016127eebd682e8b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eebd682e8b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127eebd682e8b .workday 14, left_4028abcc61277793016127eebd682e8b .workday 15, left_4028abcc61277793016127eebd682e8b .workday 16, left_4028abcc61277793016127eebd682e8b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文
第四十七条　建设单位新建建设工程，未按照规定修建人民防空工程或者未达到修建面积标准的，由人民防空主管部门给予警告，责令限期补建或者按照规定的标准补缴易地建设费，并可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817e8f99c0017e953f077a32a2 := inBand 1000000 5000000
theorem rule_ff8081817e8f99c0017e953f077a32a2 (fen : Nat) :
    fine_ff8081817e8f99c0017e953f077a32a2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e8f99c0017e953f077a32a2 999999, fine_ff8081817e8f99c0017e953f077a32a2 1000000, fine_ff8081817e8f99c0017e953f077a32a2 5000000, fine_ff8081817e8f99c0017e953f077a32a2 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文
第三十条　工会或者企业、事业单位以及其他经济组织，除因不可抗力，不得拒绝或者拖延进行集体谈判。
一方提出集体谈判要求后，另一方应当在十个工作日内予以回复。双方对谈判期限另有约定的除外。
期限余量 · 「十个工作日内」
-/
def left_4028abcc612777930161283f851c7f01 := remaining .workday 10
theorem rule_4028abcc612777930161283f851c7f01 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283f851c7f01 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161283f851c7f01 .workday 9, left_4028abcc612777930161283f851c7f01 .workday 10, left_4028abcc612777930161283f851c7f01 .workday 11, left_4028abcc612777930161283f851c7f01 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第十五条　执法检查工作方案经主任会议讨论决定后，应当在十个工作日内书面通知负责法律、法规实施的本级人民政府、人民法院或者人民检察院。
期限余量 · 「十个工作日内」
-/
def left_ff808081736ba74201741f50ce436c7c := remaining .workday 10
theorem rule_ff808081736ba74201741f50ce436c7c (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201741f50ce436c7c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736ba74201741f50ce436c7c .workday 9, left_ff808081736ba74201741f50ce436c7c .workday 10, left_ff808081736ba74201741f50ce436c7c .workday 11, left_ff808081736ba74201741f50ce436c7c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文
第九条　市主管部门应当根据建筑废弃物减排与回收利用的需要，另行编制发布强制淘汰的施工技术、工艺、设备、材料和产品目录。
施工单位不得采用列入强制淘汰目录的施工技术、工艺、设备、材料和产品。违反本规定的，由市主管部门责令限期改正，并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081818e750883018e88e7bf9707fd := inBand 5000000 20000000
theorem rule_ff8081818e750883018e88e7bf9707fd (fen : Nat) :
    fine_ff8081818e750883018e88e7bf9707fd fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081818e750883018e88e7bf9707fd 4999999, fine_ff8081818e750883018e88e7bf9707fd 5000000, fine_ff8081818e750883018e88e7bf9707fd 20000000, fine_ff8081818e750883018e88e7bf9707fd 20000001) =
    (false, true, true, false) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第五十八条　负责房屋建筑工程的消防、电梯、燃气等工程验收的部门应当自接到建设单位提交的验收申请之日起二十日内完成验收，并出具书面验收意见。
期限余量 · 「自接到建设单位提交的验收申请之日起二十日内」
-/
def left_ff8081817e8f99c0017e954da68f3384 := remaining .day 20
theorem rule_ff8081817e8f99c0017e954da68f3384 (used : Nat) :
    (∃ r : Int, left_ff8081817e8f99c0017e954da68f3384 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817e8f99c0017e954da68f3384 .day 19, left_ff8081817e8f99c0017e954da68f3384 .day 20, left_ff8081817e8f99c0017e954da68f3384 .day 21, left_ff8081817e8f99c0017e954da68f3384 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二十九条　人民法院对指定辩护的刑事案件，应当在开庭十日前，将指定辩护通知书、起诉书或者一审判决书副本、抗诉状副本、被告人的上诉状，送交法律援助机构。人民法院不在其所在地审判的，可以将指定材料送交审判地的法律援助机构。
接受指派的律师，应当自指派之日起三个工作日内将法律援助公函送交人民法院，并办理阅卷等手续。
人民法院未按本条第一款规定指定辩护的，法律援助机构有权拒绝并可以要求人民法院按照本条第一款规定重新指定。
期限余量 · 「自指派之日起三个工作日内」
-/
def left_4028abcc61277793016127e38b822293 := remaining .workday 3
theorem rule_4028abcc61277793016127e38b822293 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e38b822293 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127e38b822293 .workday 2, left_4028abcc61277793016127e38b822293 .workday 3, left_4028abcc61277793016127e38b822293 .workday 4, left_4028abcc61277793016127e38b822293 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十五条　违反本条例第九条第二款规定的，由海事部门责令停航或者停止作业，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819014e99a01905ccecf6726e9 := inBand 1000000 3000000
theorem rule_ff8081819014e99a01905ccecf6726e9 (fen : Nat) :
    fine_ff8081819014e99a01905ccecf6726e9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819014e99a01905ccecf6726e9 999999, fine_ff8081819014e99a01905ccecf6726e9 1000000, fine_ff8081819014e99a01905ccecf6726e9 3000000, fine_ff8081819014e99a01905ccecf6726e9 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文
第二十四条　价格鉴证机构应当自接受价格鉴证委托之日起五日内向委托机关提交价格鉴证结论书，价格鉴证机构与委托机关另有约定的除外。
期限余量 · 「自接受价格鉴证委托之日起五日内」
-/
def left_4028abcc61277793016127d7b47f16ad := remaining .day 5
theorem rule_4028abcc61277793016127d7b47f16ad (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d7b47f16ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127d7b47f16ad .day 4, left_4028abcc61277793016127d7b47f16ad .day 5, left_4028abcc61277793016127d7b47f16ad .day 6, left_4028abcc61277793016127d7b47f16ad .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文
第三十条　违反本条例规定，有下列情形之一的，由市、区林业主管部门责令停止违法行为，并处二百元以上五百元以下罚款；造成毁林损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）未经批准在生态公益林内用火，或者违反国家、省有关安全用火规定的；
（二）不接受森林管理人员的安全检查，擅自携带火种进入林区的；
（三）损坏森林防火设备、设施的；
（四）不服从森林防火指挥部的统一指挥，延误扑火时机，影响扑火救灾的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_2c90e5bb6a291f86016bdbe62fa53112 := inBand 20000 50000
theorem rule_2c90e5bb6a291f86016bdbe62fa53112 (fen : Nat) :
    fine_2c90e5bb6a291f86016bdbe62fa53112 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5bb6a291f86016bdbe62fa53112 19999, fine_2c90e5bb6a291f86016bdbe62fa53112 20000, fine_2c90e5bb6a291f86016bdbe62fa53112 50000, fine_2c90e5bb6a291f86016bdbe62fa53112 50001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第六十八条　大型群众性活动承办者违反本条例第二十一条规定，未做好生活垃圾分类投放提示和引导，合理安排生活垃圾的分类收集、运输的，由区主管部门责令立即改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808081736ba742017405e622eb4e3c := inBand 200000 1000000
theorem rule_ff808081736ba742017405e622eb4e3c (fen : Nat) :
    fine_ff808081736ba742017405e622eb4e3c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081736ba742017405e622eb4e3c 199999, fine_ff808081736ba742017405e622eb4e3c 200000, fine_ff808081736ba742017405e622eb4e3c 1000000, fine_ff808081736ba742017405e622eb4e3c 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第十五条　市、区动物卫生监督机构应当对屠宰场待宰的畜及市场销售的畜产品进行盐酸克伦特罗及其他有害成分的抽样检验。
盐酸克伦特罗及其他有害成分抽样检验不合格的，市市场监管部门应当及时通知该批畜产地的有关部门和采购人，自通知之日起九十日内，停止从该畜产地所在县级行政区域采购畜。
期限余量 · 「自通知之日起九十日内」
-/
def left_ff808081736ba74201740acd5e7252b7 := remaining .day 90
theorem rule_ff808081736ba74201740acd5e7252b7 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201740acd5e7252b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808081736ba74201740acd5e7252b7 .day 89, left_ff808081736ba74201740acd5e7252b7 .day 90, left_ff808081736ba74201740acd5e7252b7 .day 91, left_ff808081736ba74201740acd5e7252b7 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文
第十二条　劳动部门受理设立职业训练机构的申请后，应当自收到申请之日起二十个工作日内，作出是否批准的决定。批准设立的，发给办学许可证，并抄送同级教育行政部门备案；不批准设立的，应当给申请人书面答复。
期限余量 · 「自收到申请之日起二十个工作日内」
-/
def left_4028abcc61277793016127e3692e2270 := remaining .workday 20
theorem rule_4028abcc61277793016127e3692e2270 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3692e2270 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127e3692e2270 .workday 19, left_4028abcc61277793016127e3692e2270 .workday 20, left_4028abcc61277793016127e3692e2270 .workday 21, left_4028abcc61277793016127e3692e2270 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文
第十五条　单位用户应当于每年12月1日前向水务主管部门提交下一年度的月用水计划申请表，水务主管部门应当自受理申请之日起十五个工作日内核定下达，逾期未核定下达的，视为同意申请。
水务主管部门应当将单位申请用水计划所需要提交材料的目录和申请表的示范文本等在办公场所公示。
期限余量 · 「自受理申请之日起十五个工作日内」
-/
def left_ff8081819014e99a01905cce5fc526e4 := remaining .workday 15
theorem rule_ff8081819014e99a01905cce5fc526e4 (used : Nat) :
    (∃ r : Int, left_ff8081819014e99a01905cce5fc526e4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819014e99a01905cce5fc526e4 .workday 14, left_ff8081819014e99a01905cce5fc526e4 .workday 15, left_ff8081819014e99a01905cce5fc526e4 .workday 16, left_ff8081819014e99a01905cce5fc526e4 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文
第五十一条　违反本条例第十八条规定，将报废机电设备和机动运输工具转移他用的，由主管部门予以没收，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081736bb19d01740ffef7055bb1 := inBand 1000000 3000000
theorem rule_ff808081736bb19d01740ffef7055bb1 (fen : Nat) :
    fine_ff808081736bb19d01740ffef7055bb1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736bb19d01740ffef7055bb1 999999, fine_ff808081736bb19d01740ffef7055bb1 1000000, fine_ff808081736bb19d01740ffef7055bb1 3000000, fine_ff808081736bb19d01740ffef7055bb1 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文
第二十五条　来自同一县级行政区域内同一种类农产品，有下列情形之一的，市市场监管部门应当及时发布公告并通报该产地的有关部门：
（一）经抽样检验一年内累计三次含有国家禁止使用的农药、兽药或者其他有害物质的；
（二）含有国家禁止使用的农药、兽药或者其他有害物质严重超过规定标准的；
（三）在市场上销售后造成多人食物中毒等严重后果的。
在公告发布之日起九十日内，任何经营者不得采购有前款规定情形的农产品。
违反前款规定采购并销售农产品的，由市场监管部门将违法行为予以通报，并提醒市民谨慎选购。
期限余量 · 「九十日内」
-/
def left_ff8081819014efb401905cd015484ea5 := remaining .day 90
theorem rule_ff8081819014efb401905cd015484ea5 (used : Nat) :
    (∃ r : Int, left_ff8081819014efb401905cd015484ea5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081819014efb401905cd015484ea5 .day 89, left_ff8081819014efb401905cd015484ea5 .day 90, left_ff8081819014efb401905cd015484ea5 .day 91, left_ff8081819014efb401905cd015484ea5 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
