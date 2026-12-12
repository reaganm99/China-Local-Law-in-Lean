import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十二条　违反本条例第十条规定，饲养大型犬、烈性犬的，由公安机关责令限期妥善处置；逾期不处置的，处以五百元以下罚款，并没收犬只。
罚款上限 · 「五百元以下罚款」
-/
def check_12861f829f4b_32 := ceilingMet 50000
theorem rule_12861f829f4b_32 (actual : Nat) : check_12861f829f4b_32 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_12861f829f4b_32 49999, check_12861f829f4b_32 50000, check_12861f829f4b_32 50001) = (true, true, false) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十七条　违反本条例第二十条第三款规定，遗弃、虐待犬只的，由公安机关责令改正；拒不改正的，处以五百元以下罚款，没收遗弃或者被虐待的犬只，注销养犬登记，对违法行为人三年内不予办理养犬登记；有两次以上遗弃或者虐待犬只记录的，对违法行为人终生不予办理养犬登记。
罚款上限 · 「五百元以下罚款」
-/
def check_12861f829f4b_37 := ceilingMet 50000
theorem rule_12861f829f4b_37 (actual : Nat) : check_12861f829f4b_37 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_12861f829f4b_37 49999, check_12861f829f4b_37 50000, check_12861f829f4b_37 50001) = (true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第十四条　快递经营企业应当按照快递服务标准，在承诺的时限内完成快件的投递，并投递到约定的收件地址和收件人；交由他人代收的，应当经收件人同意。快递经营企业在交付快件时，应当提示收件人或者代收人当面查验；收件人或者代收人有权当面查验。快递经营企业应当对快件提供至少两次免费投递。
使用快递末端服务场所或者智能快件箱投递快件的，应当征得收件人同意，并及时告知收件人快递末端服务场所或者智能快件箱的名称、地址以及快件保管期限等信息。收件人不同意使用快递末端服务场所或者智能快件箱投递快件的，快递经营企业应当按照快递服务合同约定的名址提供投递服务。
因收件人所在物业管理区域禁止进入等客观情况不能按址投递的，快递经营企业应当与收件人协商确定新的投递方式。快件无法投递的，快递经营企业应当退回寄件人或者根据寄件人的要求进行处理。
数量下限 · 「至少两次」
-/
def check_fcc82348d1ae_14 := floorMet 2
theorem rule_fcc82348d1ae_14 (actual : Nat) : check_fcc82348d1ae_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fcc82348d1ae_14 1, check_fcc82348d1ae_14 2, check_fcc82348d1ae_14 3) = (false, true, true) := by decide

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文
第三十三条　违反本条例规定，采取威胁、侮辱、推搡等方式打击报复劝阻人、投诉人和举报人的，由公安机关责令改正，并处二百元以下罚款。
公民实施见义勇为、扶助等救助行为，被救助人及其近亲属故意隐瞒真相、捏造事实，企图牟取不正当利益，构成违反治安管理规定行为的，由公安机关依法处理。
罚款上限 · 「二百元以下罚款」
-/
def check_a072fd6734b9_33 := ceilingMet 20000
theorem rule_a072fd6734b9_33 (actual : Nat) : check_a072fd6734b9_33 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_a072fd6734b9_33 19999, check_a072fd6734b9_33 20000, check_a072fd6734b9_33 20001) = (true, true, false) := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文
第三十二条　违反本条例第十四条第二款规定，攀爬、踩踏、刻划、涂污、损坏不可移动文物尚不严重，或者损毁、擅自移动文物保护单位标志的，由文物所在地乡（镇）人民政府、街道办事处责令改正，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_ccd1e62d2979_32 := ceilingMet 20000
theorem rule_ccd1e62d2979_32 (actual : Nat) : check_ccd1e62d2979_32 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ccd1e62d2979_32 19999, check_ccd1e62d2979_32 20000, check_ccd1e62d2979_32 20001) = (true, true, false) := by decide

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文
第三十一条　违反本条例第二十一条第二款规定，擅自移动或者损毁海绵城市设施警示标识标牌的，由海绵城市建设管理主管部门或者其他有关部门按照职责分工责令限期改正；逾期不改正的，处以二百元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十二条第一款规定，擅自挖掘、拆除、改动、侵占或者损毁海绵城市设施的，由海绵城市建设管理主管部门或者其他有关部门依法给予处罚；造成损失的，依法承担赔偿责任。
罚款上限 · 「二百元以下罚款」
-/
def check_a9f786702985_31 := ceilingMet 20000
theorem rule_a9f786702985_31 (actual : Nat) : check_a9f786702985_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_a9f786702985_31 19999, check_a9f786702985_31 20000, check_a9f786702985_31 20001) = (true, true, false) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第二十二条　业主大会会议可以采用集体讨论的形式，也可以采用书面征求意见或者电子投票的形式。
集体讨论、书面征求意见或者电子投票产生的表决结果应当在物业管理区域内显著位置公示，公示期不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_56d1cfab6dd6_22 := floorMet 15
theorem rule_56d1cfab6dd6_22 (actual : Nat) : check_56d1cfab6dd6_22 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_56d1cfab6dd6_22 14, check_56d1cfab6dd6_22 15, check_56d1cfab6dd6_22 16) = (false, true, true) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第二十三条　业主委员会是业主大会的执行机构，由业主大会会议选举产生。业主委员会委员由五至十一人单数组成，实行任期制，每届任期由管理规约确定，最长不超过五年，可连选连任。
数量上限 · 「不超过五年」
-/
def check_56d1cfab6dd6_23 := ceilingMet 5
theorem rule_56d1cfab6dd6_23 (actual : Nat) : check_56d1cfab6dd6_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_56d1cfab6dd6_23 4, check_56d1cfab6dd6_23 5, check_56d1cfab6dd6_23 6) = (true, true, false) := by decide

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文
第二十二条　重点排污单位每年应当组织员工接受不少于4学时的生态环境教育培训。
重点排污单位应当建立生态环境教育台账，记录生态环境教育计划、培训过程、总结评估等内容。台账保存期限不得少于3年。
数量下限 · 「不得少于3年」
-/
def check_64c2593cbcf4_22 := floorMet 3
theorem rule_64c2593cbcf4_22 (actual : Nat) : check_64c2593cbcf4_22 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_64c2593cbcf4_22 2, check_64c2593cbcf4_22 3, check_64c2593cbcf4_22 4) = (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第八条　电梯机房、井道、底坑、通道等土建工程的设计及施工应当符合法律、法规以及有关技术规范和相关标准的要求。
建设单位采购电梯时，电梯的选型和配置应当与建筑结构、使用需求相适应，并保障安全、急救、消防、通信、无障碍通行等需要。公共交通场所的自动扶梯和自动人行道，应当选用符合相关标准要求的公共交通型电梯。乘客电梯应当具备停电自动平层功能。
建设单位、建筑施工单位不得将电梯用于运载建筑材料、建筑垃圾等工程建设施工作业。
建设单位应当对电梯土建工程承担防渗漏保修责任。防渗漏保修期限自工程竣工验收合格之日起计算，不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_3c3275fb22f5_8 := floorMet 5
theorem rule_3c3275fb22f5_8 (actual : Nat) : check_3c3275fb22f5_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3c3275fb22f5_8 4, check_3c3275fb22f5_8 5, check_3c3275fb22f5_8 6) = (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第十三条　电梯制造单位对其制造的电梯安全性能负责。
电梯制造单位应当明确电梯的质量保证期限以及电梯主要部件的设计使用年限或者次数。电梯主要部件和安全保护装置的质量保证期限自监督检验合格起不得低于五年。在质量保证期限内存在质量问题的，电梯制造单位应当予以免费修理或者更换。
数量下限 · 「不得低于五年」
-/
def check_3c3275fb22f5_13 := floorMet 5
theorem rule_3c3275fb22f5_13 (actual : Nat) : check_3c3275fb22f5_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3c3275fb22f5_13 4, check_3c3275fb22f5_13 5, check_3c3275fb22f5_13 6) = (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第三十条　电梯检验、检测机构及其检验、检测人员不得从事电梯及电梯部件的生产、经营活动，不得推荐或者监制、监销电梯及电梯部件，不得从事电梯维护保养活动，现场具有检验、检测资格的人员不得少于二人。
数量下限 · 「不得少于二人」
-/
def check_3c3275fb22f5_30 := floorMet 2
theorem rule_3c3275fb22f5_30 (actual : Nat) : check_3c3275fb22f5_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3c3275fb22f5_30 1, check_3c3275fb22f5_30 2, check_3c3275fb22f5_30 3) = (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第四十条　违反本条例第十七条规定，电梯安装、改造、修理单位以订立虚假合同、虚构合同标的等方式不缴或者少缴电梯监督检验费用的，由市场监督管理部门责令限期补缴电梯监督检验费用，给予警告，并可处以三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_3c3275fb22f5_40 := ceilingMet 3000000
theorem rule_3c3275fb22f5_40 (actual : Nat) : check_3c3275fb22f5_40 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_3c3275fb22f5_40 2999999, check_3c3275fb22f5_40 3000000, check_3c3275fb22f5_40 3000001) = (true, true, false) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第四十一条　违反本条例第十九条规定，涂改、倒卖、出租、出借或者以其他形式非法转让特种设备作业人员证的，由市场监督管理部门处以一千元以下罚款。涂改、倒卖、出租、出借或者以其他形式非法转让其他从业人员资格证书的，由市场监督管理部门责令改正，给予警告；有违法所得的，没收违法所得。
罚款上限 · 「一千元以下罚款」
-/
def check_3c3275fb22f5_41 := ceilingMet 100000
theorem rule_3c3275fb22f5_41 (actual : Nat) : check_3c3275fb22f5_41 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_3c3275fb22f5_41 99999, check_3c3275fb22f5_41 100000, check_3c3275fb22f5_41 100001) = (true, true, false) := by decide

end LocalLaw.Supplement
