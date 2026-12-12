import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第十一条　对归德府古城内的历史街巷，保护其走向、宽度、空间尺度、两侧界面历史风貌，保持界面连续性。历史街巷沿街建筑应当保持历史尺度，建筑檐口高不得超过六米。
数量上限 · 「不得超过六米」
-/
def check_a385226236e7_11 := ceilingMet 6
theorem rule_a385226236e7_11 (actual : Nat) : check_a385226236e7_11 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a385226236e7_11 5, check_a385226236e7_11 6, check_a385226236e7_11 7) = (true, true, false) := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文
第十一条　城镇中小学校、幼儿园布局，应当按照国家、省有关规定执行，并且符合下列标准：
（一）按照每千人口四十五名幼儿配套建设相应规模幼儿园，生均用地面积不低于十五平方米，办园规模不宜少于六个班，不宜超过十二个班，服务半径不宜超过五百米；
（二）按照每千人口一百名小学生配套建设相应规模小学，二十四个教学班以下的生均用地面积不低于十八平方米，三十个教学班以上的生均用地面积不低于十七平方米，服务半径不宜超过五百米；
（三）按照每千人口五十名初中生配套建设相应规模初中，二十四个教学班以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米，服务半径不宜超过一千米；
（四）按照每千人口三十名高中生配套建设相应规模普通高中，二十四个教学班以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米。
寄宿制学校生均用地面积应当增加四至五平方米。
学校用地条件受到限制的旧城区等特殊地区，生均用地面积基本标准在满足教育需求的情况下可以适当降低。
新建的小学、初中原则上不超过二千人规模，九年一贯制学校、十二年一贯制学校义务教育阶段不超过二千五百人规模。新建的普通高中学校不超过三千人规模。
数量上限 · 「不超过二千人」
-/
def check_66a9bb86ca12_11 := ceilingMet 2000
theorem rule_66a9bb86ca12_11 (actual : Nat) : check_66a9bb86ca12_11 actual = true ↔ actual - 2000 = 0 :=
  ceiling_excess 2000 actual
example : (check_66a9bb86ca12_11 1999, check_66a9bb86ca12_11 2000, check_66a9bb86ca12_11 2001) = (true, true, false) := by decide

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文
第十一条　因工程建设需要临时占用城区河道的，使用单位应当制定河道保护和恢复方案。
临时占用的期限不得超过二年；确需延期的，可以申请延期一次，延长期不得超过一年。
使用期满后，使用单位应当按照河道保护和恢复方案确定的时间恢复河道原状。逾期不恢复的，由建设项目所在地水行政主管部门依法组织恢复，所需费用由使用单位承担。
数量上限 · 「不得超过二年」
-/
def check_dc52aa856450_11 := ceilingMet 2
theorem rule_dc52aa856450_11 (actual : Nat) : check_dc52aa856450_11 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_dc52aa856450_11 1, check_dc52aa856450_11 2, check_dc52aa856450_11 3) = (true, true, false) := by decide

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文
第十三条　在人民代表大会闭会期间，人大代表联络站应当每月组织人大代表至少开展一次活动。
全国人大代表和省人大代表按照国家和省有关规定进站开展活动；市人大代表每年进站活动不少于二次；县（市）、区、乡镇人大代表每年进站活动不少于三次。
数量下限 · 「不少于二次」
-/
def check_b7bcab7ca50f_13 := floorMet 2
theorem rule_b7bcab7ca50f_13 (actual : Nat) : check_b7bcab7ca50f_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b7bcab7ca50f_13 1, check_b7bcab7ca50f_13 2, check_b7bcab7ca50f_13 3) = (false, true, true) := by decide

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文
第二十四条　行政执法部门对市场主体进行行政检查，行政执法人员不得少于两人，应当文明执法，主动出示行政执法证件，检查结束后，执法主体应当向被检查对象作出书面决定或者结论。不出示行政执法证件、不按法定程序执法的，市场主体有权拒绝接受检查并向执法监督部门投诉。
实施检查的部门及其工作人员应当为市场主体保守商业秘密和个人隐私，不得非法妨碍市场主体正常的生产经营活动，不得索取或者收受财物，不得谋取非法利益。
数量下限 · 「不得少于两人」
-/
def check_fb1d9cc573bc_24 := floorMet 2
theorem rule_fb1d9cc573bc_24 (actual : Nat) : check_fb1d9cc573bc_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_fb1d9cc573bc_24 1, check_fb1d9cc573bc_24 2, check_fb1d9cc573bc_24 3) = (false, true, true) := by decide

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文
第三十五条　供水、供电、供气、供热等公用企事业单位、中介服务机构违反本条例规定损害营商环境的，由有关部门责令改正，依照有关法律、法规追究相关责任，并将违法情况纳入信用信息共享平台。
行业协会、商会违反本条例规定损害营商环境的，由登记管理机关责令改正，可以限期停止活动，并可以责令撤换直接负责的主管人员；有违法所得的，没收违法所得，可以并处违法所得三倍以上五倍以下罚款；情节严重的，予以撤销登记。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_fb1d9cc573bc_35 := scaledBand 3 5
theorem rule_fb1d9cc573bc_35 (base paid : Nat) :
    check_fb1d9cc573bc_35 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_fb1d9cc573bc_35 101 302, check_fb1d9cc573bc_35 101 303, check_fb1d9cc573bc_35 101 505, check_fb1d9cc573bc_35 101 506, check_fb1d9cc573bc_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第二十四条　按照规定住宅小区应当设置消防控制室的，应当按照国家标准配备值班操作人员，实行二十四小时值班制度，每班不少于二人。
消防控制室值班操作人员应当依法取得相应等级的职业资格，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。
数量下限 · 「不少于二人」
-/
def check_a8c97fc4fc55_24 := floorMet 2
theorem rule_a8c97fc4fc55_24 (actual : Nat) : check_a8c97fc4fc55_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a8c97fc4fc55_24 1, check_a8c97fc4fc55_24 2, check_a8c97fc4fc55_24 3) = (false, true, true) := by decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文
第二十四条　因建设工程施工需要临时占用黄河故道湿地的，建设单位应当制定湿地保护和恢复方案，明确湿地占用范围、期限、用途及占用期限届满后的恢复期限。
经批准临时占用湿地的，不得修建永久性建筑物、构筑物，不得改变湿地生态系统的基本功能。临时占用湿地不得超过二年。临时占用期限届满后，建设单位应当按照湿地保护和恢复方案及时恢复湿地。
临时占用省级以上重要湿地，按照国家和省有关规定执行。国家和省对临时占用一般湿地另有规定的，从其规定。
数量上限 · 「不得超过二年」
-/
def check_7594c013bc0d_24 := ceilingMet 2
theorem rule_7594c013bc0d_24 (actual : Nat) : check_7594c013bc0d_24 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_7594c013bc0d_24 1, check_7594c013bc0d_24 2, check_7594c013bc0d_24 3) = (true, true, false) := by decide

end LocalLaw.Supplement
