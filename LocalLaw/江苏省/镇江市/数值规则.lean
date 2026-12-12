import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第五十条　自发生下列情形之日起十五日内，物业服务企业应当退出物业服务区域，双方对退出期限有约定的除外：
（一）物业服务合同依法、依约解除的；
（二）经人民法院判决或者仲裁机构裁决物业服务企业应当退出的；
（三）物业服务企业营业执照被依法吊销的；
（四）依法不得继续从事物业服务活动的其他情形。
期限余量 · 「自发生下列情形之日起十五日内」
-/
def left_ff80818197ef49f70197f334eba6104f := remaining .day 15
theorem rule_ff80818197ef49f70197f334eba6104f (used : Nat) :
    (∃ r : Int, left_ff80818197ef49f70197f334eba6104f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818197ef49f70197f334eba6104f .day 14, left_ff80818197ef49f70197f334eba6104f .day 15, left_ff80818197ef49f70197f334eba6104f .day 16, left_ff80818197ef49f70197f334eba6104f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文
第四十六条　违反本条例第二十八条第一款规定，在农村公路建筑控制区内修建、扩建建筑物或者地面构筑物的，由交通运输主管部门责令限期拆除，并可以处五千元以上五万元以下的罚款；逾期不拆除的，依照有关法律法规处理。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_2c90e5ba65c68cf70167e01388444443 := inBand 500000 5000000
theorem rule_2c90e5ba65c68cf70167e01388444443 (fen : Nat) :
    fine_2c90e5ba65c68cf70167e01388444443 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167e01388444443 499999, fine_2c90e5ba65c68cf70167e01388444443 500000, fine_2c90e5ba65c68cf70167e01388444443 5000000, fine_2c90e5ba65c68cf70167e01388444443 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第三十五条　违反本条例第十九条第二项规定，农贸市场开办者未落实市容环卫责任人有关规定的，由城市管理部门责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081818a22132f018a25384b010854 := inBand 20000 200000
theorem rule_ff8081818a22132f018a25384b010854 (fen : Nat) :
    fine_ff8081818a22132f018a25384b010854 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081818a22132f018a25384b010854 19999, fine_ff8081818a22132f018a25384b010854 20000, fine_ff8081818a22132f018a25384b010854 200000, fine_ff8081818a22132f018a25384b010854 200001) =
    (false, true, true, false) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文
第五十条　市人民代表大会及其常务委员会制定的地方性法规在拟提请审议通过的两个月前，一般应当将法规草案及有关资料送省人民代表大会常务委员会征求意见。
市人民代表大会及其常务委员会制定的地方性法规，自通过之日起十五日内报请省人民代表大会常务委员会批准。
报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081818f19d70e018f61ed54f35ab8 := remaining .day 15
theorem rule_ff8081818f19d70e018f61ed54f35ab8 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f61ed54f35ab8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d70e018f61ed54f35ab8 .day 14, left_ff8081818f19d70e018f61ed54f35ab8 .day 15, left_ff8081818f19d70e018f61ed54f35ab8 .day 16, left_ff8081818f19d70e018f61ed54f35ab8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文
第二十条　违反本条例第十一条第一款第二项规定，攀爬南朝陵墓石刻的，由文物行政部门给予警告，可以并处二百元以上五百元以下的罚款。
对违反本条例其他规定的行为，依照《中华人民共和国文物保护法》等法律、法规的有关规定进行处罚；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081819b697220019b738b6eaa0e2f := inBand 20000 50000
theorem rule_ff8081819b697220019b738b6eaa0e2f (fen : Nat) :
    fine_ff8081819b697220019b738b6eaa0e2f fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819b697220019b738b6eaa0e2f 19999, fine_ff8081819b697220019b738b6eaa0e2f 20000, fine_ff8081819b697220019b738b6eaa0e2f 50000, fine_ff8081819b697220019b738b6eaa0e2f 50001) =
    (false, true, true, false) := by decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第十一条　保护规划依照法律、法规及有关规定报批。
保护规划应当自批准之日起三十日内，在政府网站和主要新闻媒体上公布。
经批准的保护规划，未经法定程序不得修改。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8080816fbc57c1016fc10d8e50076f := remaining .day 30
theorem rule_ff8080816fbc57c1016fc10d8e50076f (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fc10d8e50076f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c1016fc10d8e50076f .day 29, left_ff8080816fbc57c1016fc10d8e50076f .day 30, left_ff8080816fbc57c1016fc10d8e50076f .day 31, left_ff8080816fbc57c1016fc10d8e50076f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第三十七条　违反本条例第二十五条第一项、第二项规定，对被破坏的山体未进行修复治理的，由自然资源主管部门责令限期改正；逾期不改正的，处以五万元以上二十万元以下罚款，被破坏的山体由自然资源主管部门代为修复治理，所需费用由责任人承担。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081819ff541ea01a084f165343603 := inBand 5000000 20000000
theorem rule_ff8081819ff541ea01a084f165343603 (fen : Nat) :
    fine_ff8081819ff541ea01a084f165343603 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a084f165343603 4999999, fine_ff8081819ff541ea01a084f165343603 5000000, fine_ff8081819ff541ea01a084f165343603 20000000, fine_ff8081819ff541ea01a084f165343603 20000001) =
    (false, true, true, false) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第三十条　鉴定委托人、利害关系人对房屋安全鉴定报告有异议的，可以自收到鉴定报告之日起十个工作日内向市住房和城乡建设部门申请复核。
市住房和城乡建设部门应当自收到复核申请之日起二十个工作日内组织相关专家进行复核，并出具复核意见。复核意见与鉴定报告结论一致的，相关费用由申请人承担；复核意见与鉴定报告结论不一致的，相关费用由原鉴定单位承担。
期限余量 · 「自收到复核申请之日起二十个工作日内」
-/
def left_ff808181857bbb76018585369b931355 := remaining .workday 20
theorem rule_ff808181857bbb76018585369b931355 (used : Nat) :
    (∃ r : Int, left_ff808181857bbb76018585369b931355 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181857bbb76018585369b931355 .workday 19, left_ff808181857bbb76018585369b931355 .workday 20, left_ff808181857bbb76018585369b931355 .workday 21, left_ff808181857bbb76018585369b931355 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文
第十六条　违反本条例第七条第二款、第八条、第九条、第十一条、第十三条规定的，由有关部门按照各自职责，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a084f1d7c92963 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a084f1d7c92963 (fen : Nat) :
    fine_ff8081819ff54ab801a084f1d7c92963 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a084f1d7c92963 999999, fine_ff8081819ff54ab801a084f1d7c92963 1000000, fine_ff8081819ff54ab801a084f1d7c92963 10000000, fine_ff8081819ff54ab801a084f1d7c92963 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文
第三十八条　违反本条例第二十条第一款第十项规定，从建筑物、构筑物向外抛掷物品的，由公安机关依法及时调查，查清责任人，予以警告或者处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80818197ef49f70197f3342a5b1046 := inBand 10000 50000
theorem rule_ff80818197ef49f70197f3342a5b1046 (fen : Nat) :
    fine_ff80818197ef49f70197f3342a5b1046 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80818197ef49f70197f3342a5b1046 9999, fine_ff80818197ef49f70197f3342a5b1046 10000, fine_ff80818197ef49f70197f3342a5b1046 50000, fine_ff80818197ef49f70197f3342a5b1046 50001) =
    (false, true, true, false) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第五十四条　违反本条例规定，燃放孔明灯等产生明火的空中漂移物的，由城市管理执法主管部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819b697249019b739195ff03c3 := inBand 5000 20000
theorem rule_ff8081819b697249019b739195ff03c3 (fen : Nat) :
    fine_ff8081819b697249019b739195ff03c3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819b697249019b739195ff03c3 4999, fine_ff8081819b697249019b739195ff03c3 5000, fine_ff8081819b697249019b739195ff03c3 20000, fine_ff8081819b697249019b739195ff03c3 20001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第三十七条　违反本条例第八条第二款规定，将报废的零部件用于电梯生产的，由特种设备安全监督管理部门责令改正，没收违法所得，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff80808175265dd4017588731209528c := inBand 2000000 20000000
theorem rule_ff80808175265dd4017588731209528c (fen : Nat) :
    fine_ff80808175265dd4017588731209528c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808175265dd4017588731209528c 1999999, fine_ff80808175265dd4017588731209528c 2000000, fine_ff80808175265dd4017588731209528c 20000000, fine_ff80808175265dd4017588731209528c 20000001) =
    (false, true, true, false) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第三十三条　违反本条例规定，施工单位在施工过程中，对周围景物、水体、野生动植物资源和地形地貌及公共设施造成破坏的，由三山南山风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a084f2c2983613 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a084f2c2983613 (fen : Nat) :
    fine_ff8081819ff541ea01a084f2c2983613 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a084f2c2983613 1999999, fine_ff8081819ff541ea01a084f2c2983613 2000000, fine_ff8081819ff541ea01a084f2c2983613 10000000, fine_ff8081819ff541ea01a084f2c2983613 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文
第三十五条　违反本条例规定，在水产种质资源保护区内建设排污口的，由市、县级市（区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a084f0bc032954 := inBand 50000000 100000000
theorem rule_ff8081819ff54ab801a084f0bc032954 (fen : Nat) :
    fine_ff8081819ff54ab801a084f0bc032954 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a084f0bc032954 49999999, fine_ff8081819ff54ab801a084f0bc032954 50000000, fine_ff8081819ff54ab801a084f0bc032954 100000000, fine_ff8081819ff54ab801a084f0bc032954 100000001) =
    (false, true, true, false) := by decide

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文
第十四条　市、辖市（区）文化主管部门应当将评审委员会提出的非遗代表性传承人推荐名单向社会公示，公示期为二十日。对公示有异议的单位或者个人，应当在公示期内向市、辖市（区）文化主管部门提交异议书。市、辖市（区）文化主管部门应当在公示期满后十五日内提出处理意见，以书面形式答复异议方。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282ee27a724a := remaining .day 15
theorem rule_4028abcc612777930161282ee27a724a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ee27a724a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282ee27a724a .day 14, left_4028abcc612777930161282ee27a724a .day 15, left_4028abcc612777930161282ee27a724a .day 16, left_4028abcc612777930161282ee27a724a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文
第二十八条　违反本条例第九条第一项规定的，由食品药品监督管理部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；情节严重的，依法吊销食品生产许可证。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def fine_4028abcc61277793016127c3ca3904ad := inBand 10000000 15000000
theorem rule_4028abcc61277793016127c3ca3904ad (fen : Nat) :
    fine_4028abcc61277793016127c3ca3904ad fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (fine_4028abcc61277793016127c3ca3904ad 9999999, fine_4028abcc61277793016127c3ca3904ad 10000000, fine_4028abcc61277793016127c3ca3904ad 15000000, fine_4028abcc61277793016127c3ca3904ad 15000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
