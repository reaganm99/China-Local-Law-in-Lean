import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文
第三十一条　违反本条例第十五条第五项规定的，由县级人民政府确定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081817a389105017a61162c782b73 := inBand 5000 20000
theorem rule_ff8081817a389105017a61162c782b73 (fen : Nat) :
    fine_ff8081817a389105017a61162c782b73 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817a389105017a61162c782b73 4999, fine_ff8081817a389105017a61162c782b73 5000, fine_ff8081817a389105017a61162c782b73 20000, fine_ff8081817a389105017a61162c782b73 20001) =
    (false, true, true, false) := by decide

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文
第三十条　被收容的依法登记的走失犬，犬只收容所应当自犬只被收容之日起三个工作日内通知养犬人认领。
养犬人应当自收到通知之日起五日内，凭养犬登记证到犬只收容所认领。
期限余量 · 「自收到通知之日起五日内」
-/
def left_ff808081752b7d4301756e3abce54023 := remaining .day 5
theorem rule_ff808081752b7d4301756e3abce54023 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301756e3abce54023 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808081752b7d4301756e3abce54023 .day 4, left_ff808081752b7d4301756e3abce54023 .day 5, left_ff808081752b7d4301756e3abce54023 .day 6, left_ff808081752b7d4301756e3abce54023 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文
第三十三条　违反本条例规定，历史建筑的保护责任人无正当理由，未履行维护和修缮责任，造成历史建筑损毁的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处二十万元以上五十万元以下的罚款，对个人处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff8081819014ec3f019034b81ca01508 := inBand 20000000 50000000
theorem rule_ff8081819014ec3f019034b81ca01508 (fen : Nat) :
    fine_ff8081819014ec3f019034b81ca01508 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081819014ec3f019034b81ca01508 19999999, fine_ff8081819014ec3f019034b81ca01508 20000000, fine_ff8081819014ec3f019034b81ca01508 50000000, fine_ff8081819014ec3f019034b81ca01508 50000001) =
    (false, true, true, false) := by decide

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文
第十八条　禁止采伐古树名木。
因重大植物疫情防控、抢险救灾等特殊紧急情形，依法采取应急处置措施采伐古树名木的，县级人民政府有关部门应当及时通知县级人民政府古树名木主管部门。县级人民政府古树名木主管部门应当在应急处置工作结束后三十日内将有关情况逐级报告至省人民政府古树名木主管部门。
期限余量 · 「三十日内」
-/
def left_ff8081819e48b493019eca3366a73e98 := remaining .day 30
theorem rule_ff8081819e48b493019eca3366a73e98 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019eca3366a73e98 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b493019eca3366a73e98 .day 29, left_ff8081819e48b493019eca3366a73e98 .day 30, left_ff8081819e48b493019eca3366a73e98 .day 31, left_ff8081819e48b493019eca3366a73e98 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文
第三十五条　违反本条例第十四条第二款规定，造成泄漏、遗撒的，由环境卫生行政主管部门责令清除，按污染面积每平方米处以十元以上五十元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def fine_2c90e5b9681cdbbd01688352e3d11988 := inBand 1000 5000
theorem rule_2c90e5b9681cdbbd01688352e3d11988 (fen : Nat) :
    fine_2c90e5b9681cdbbd01688352e3d11988 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (fine_2c90e5b9681cdbbd01688352e3d11988 999, fine_2c90e5b9681cdbbd01688352e3d11988 1000, fine_2c90e5b9681cdbbd01688352e3d11988 5000, fine_2c90e5b9681cdbbd01688352e3d11988 5001) =
    (false, true, true, false) := by decide

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文
第十六条　热源单位和供热单位不得擅自停业、歇业。要求停业或者歇业的，应当在采暖期开始六个月前向供热行政主管部门提出申请，供热行政主管部门应当自收到申请之日起二十日内做出是否批准的决定。做出批准决定的，应当对供热范围内的用户做出妥善安排。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff8081817b96962b017b9f405b3a117f := remaining .day 20
theorem rule_ff8081817b96962b017b9f405b3a117f (used : Nat) :
    (∃ r : Int, left_ff8081817b96962b017b9f405b3a117f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817b96962b017b9f405b3a117f .day 19, left_ff8081817b96962b017b9f405b3a117f .day 20, left_ff8081817b96962b017b9f405b3a117f .day 21, left_ff8081817b96962b017b9f405b3a117f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文
第五十九条　违反本条例第四十五条规定，管理单位、个人或者作业者未及时清除渣土、淤泥、枝叶等杂物、废弃物，影响城市市容和环境卫生的，由城市市容和环境卫生行政主管部门责令限期改正；逾期未改正的，处每平方米十元以上五十元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def fine_ff80818187aa33300187b736cc582548 := inBand 1000 5000
theorem rule_ff80818187aa33300187b736cc582548 (fen : Nat) :
    fine_ff80818187aa33300187b736cc582548 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (fine_ff80818187aa33300187b736cc582548 999, fine_ff80818187aa33300187b736cc582548 1000, fine_ff80818187aa33300187b736cc582548 5000, fine_ff80818187aa33300187b736cc582548 5001) =
    (false, true, true, false) := by decide

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文
第四十七条　供水单位有下列行为之一的，由城镇供水主管部门责令改正，并处罚款：
（一）未取得城镇供水特许经营权或者超越特许经营权范围从事城镇供水经营的，处一万元以上十万元以下罚款；
（二）供水水质未达到国家规定标准的，处五万以上二十万元以下罚款；
（三）擅自停止供水或者未履行停水通知义务的，处一万元以上五万元以下罚款；
（四）供水设施发生故障后未及时抢修的，处一万元以上五万元以下罚款；
（五）未按照规定对供水设施清洗、消毒的，处一万元以上五万元以下罚款。
二次供水设施管理单位违反本条例规定，有前款第二项、第三项、第四项、第五项行为之一或者未采取防污染措施的，由城镇供水主管部门责令限期改正，予以警告，并处三万元罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80808174670a67017467cf9922034a := inBand 1000000 10000000
theorem rule_ff80808174670a67017467cf9922034a (fen : Nat) :
    fine_ff80808174670a67017467cf9922034a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808174670a67017467cf9922034a 999999, fine_ff80808174670a67017467cf9922034a 1000000, fine_ff80808174670a67017467cf9922034a 10000000, fine_ff80808174670a67017467cf9922034a 10000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文
第二十五条　违反本条例规定，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少扬尘、粉尘和气态污染物排放的，由市、县级人民政府生态环境等主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff80808172b5fee80172da4962961083 := inBand 2000000 20000000
theorem rule_ff80808172b5fee80172da4962961083 (fen : Nat) :
    fine_ff80808172b5fee80172da4962961083 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808172b5fee80172da4962961083 1999999, fine_ff80808172b5fee80172da4962961083 2000000, fine_ff80808172b5fee80172da4962961083 20000000, fine_ff80808172b5fee80172da4962961083 20000001) =
    (false, true, true, false) := by decide

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文
第四十二条　违反本条例第二十七条第四款规定的，由工业和信息化行政主管部门责令改正，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff80808172b5f6e30172da4d1a7511de := inBand 20000000 50000000
theorem rule_ff80808172b5f6e30172da4d1a7511de (fen : Nat) :
    fine_ff80808172b5f6e30172da4d1a7511de fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80808172b5f6e30172da4d1a7511de 19999999, fine_ff80808172b5f6e30172da4d1a7511de 20000000, fine_ff80808172b5f6e30172da4d1a7511de 50000000, fine_ff80808172b5f6e30172da4d1a7511de 50000001) =
    (false, true, true, false) := by decide

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文
第十七条　快递用户对快递企业服务质量不满意的，可以向快递企业投诉。快递企业应当自接到投诉之日起七日内予以处理，并将处理结果告知投诉人。
快递用户对快递企业的处理结果有异议，或者在七日内未收到处理结果的，可以向邮政管理部门申诉。邮政管理部门应当在接到申诉之日起三十日内向申诉人作出答复。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff8081818e750aac018edfc69dce4e85 := remaining .day 7
theorem rule_ff8081818e750aac018edfc69dce4e85 (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018edfc69dce4e85 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818e750aac018edfc69dce4e85 .day 6, left_ff8081818e750aac018edfc69dce4e85 .day 7, left_ff8081818e750aac018edfc69dce4e85 .day 8, left_ff8081818e750aac018edfc69dce4e85 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文
第四十三条　本市实行企业登记、公章刻制等政务服务事项一窗受理、并行办理制度。对一般经营项目的企业开办，申请人提交材料齐全的，应当即时办结；不能即时办结的，应当在一个工作日内办结。
期限余量 · 「一个工作日内」
-/
def left_ff80818189e35e49018a02cc727f43b5 := remaining .workday 1
theorem rule_ff80818189e35e49018a02cc727f43b5 (used : Nat) :
    (∃ r : Int, left_ff80818189e35e49018a02cc727f43b5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff80818189e35e49018a02cc727f43b5 .workday 0, left_ff80818189e35e49018a02cc727f43b5 .workday 1, left_ff80818189e35e49018a02cc727f43b5 .workday 2, left_ff80818189e35e49018a02cc727f43b5 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文
第十五条　申请河道采砂由当地县级人民政府行政许可部门受理。县级人民政府行政许可部门受理河道采砂申请后，属于本级审批的，应当自受理申请之日起20日内作出是否准予许可的决定，批准许可的，5日内向省人民政府水行政主管部门河系管理机构备案。属于市级人民政府行政许可部门审批的，县级人民政府行政许可部门应当确定开采地点坐标，核实有无边界争议和开采不良记录，自受理之日起5日内提出初审意见，报市人民政府行政许可部门审批。
市人民政府行政许可部门应当自收到县级人民政府行政许可部门初审意见之日起20日内作出是否批准的决定。批准许可的，5日内向省人民政府水行政主管部门河系管理机构备案。
期限余量 · 「自受理之日起5日内」
-/
def left_2c90e5ba64fa820601657a64f9a30aab := remaining .day 5
theorem rule_2c90e5ba64fa820601657a64f9a30aab (used : Nat) :
    (∃ r : Int, left_2c90e5ba64fa820601657a64f9a30aab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5ba64fa820601657a64f9a30aab .day 4, left_2c90e5ba64fa820601657a64f9a30aab .day 5, left_2c90e5ba64fa820601657a64f9a30aab .day 6, left_2c90e5ba64fa820601657a64f9a30aab .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文
第四十三条　违反本条例规定，在百泉泉域保护范围以及岩溶强发育、存在较多落水洞和岩溶漏斗的区域内，新建、改建、扩建造成地下水污染的建设项目的，由市或者县级人民政府生态环境主管部门处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808181971b83ab019781f1bfad0f96 := inBand 10000000 50000000
theorem rule_ff808181971b83ab019781f1bfad0f96 (fen : Nat) :
    fine_ff808181971b83ab019781f1bfad0f96 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181971b83ab019781f1bfad0f96 9999999, fine_ff808181971b83ab019781f1bfad0f96 10000000, fine_ff808181971b83ab019781f1bfad0f96 50000000, fine_ff808181971b83ab019781f1bfad0f96 50000001) =
    (false, true, true, false) := by decide

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文
第四十七条　社会信用服务机构、行业协会商会和平台企业及其工作人员,违反本条例规定,有下列行为之一的,由社会信用主管部门或者法律、法规规定的部门责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上三十万元以下罚款；对负有直接责任的工作人员处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；造成信用主体合法权益损害的，依法承担民事责任；构成犯罪的,依法追究刑事责任：
（一）违法归集信用信息的；
（二）违法获取、出售、泄露、传播信用信息的；
（三）非法窃取、篡改、虚构、损毁信用信息的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818180929401818aa15b876041 := inBand 1000000 3000000
theorem rule_ff8081818180929401818aa15b876041 (fen : Nat) :
    fine_ff8081818180929401818aa15b876041 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818180929401818aa15b876041 999999, fine_ff8081818180929401818aa15b876041 1000000, fine_ff8081818180929401818aa15b876041 3000000, fine_ff8081818180929401818aa15b876041 3000001) =
    (false, true, true, false) := by decide

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文
第十五条　对未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808175265dd40175d900b391049a := inBand 1000000 5000000
theorem rule_ff80808175265dd40175d900b391049a (fen : Nat) :
    fine_ff80808175265dd40175d900b391049a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd40175d900b391049a 999999, fine_ff80808175265dd40175d900b391049a 1000000, fine_ff80808175265dd40175d900b391049a 5000000, fine_ff80808175265dd40175d900b391049a 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
