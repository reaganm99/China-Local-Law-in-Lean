import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文
第三十九条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
期限余量 · 「自通过之日起十五日内」
-/
def left_4028abcc6127779301612817365e57ce := remaining .day 15
theorem rule_4028abcc6127779301612817365e57ce (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817365e57ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612817365e57ce .day 14, left_4028abcc6127779301612817365e57ce .day 15, left_4028abcc6127779301612817365e57ce .day 16, left_4028abcc6127779301612817365e57ce .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文
第二十六条　业主委员会应当与业主大会决定选聘的物业服务人签订书面物业服务合同。物业服务人应当自物业服务合同签订之日起十五日内，将物业服务合同报所在地县（市、区）物业主管部门备案。
市物业主管部门应当发布住宅小区物业服务指导标准，明确物业服务内容。物业服务合同对物业服务事项、服务质量约定不明确的，参照物业服务指导标准执行。
期限余量 · 「自物业服务合同签订之日起十五日内」
-/
def left_ff808181968021090196c792c3ac68fb := remaining .day 15
theorem rule_ff808181968021090196c792c3ac68fb (used : Nat) :
    (∃ r : Int, left_ff808181968021090196c792c3ac68fb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181968021090196c792c3ac68fb .day 14, left_ff808181968021090196c792c3ac68fb .day 15, left_ff808181968021090196c792c3ac68fb .day 16, left_ff808181968021090196c792c3ac68fb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文
第三十五条　违反本条例第十九条规定的，由住房和城乡建设部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处50万元以上100万元以下的罚款，对个人并处5万元以上10万元以下的罚款。
罚款区间 · 「50万元以上100万元以下的罚款」
-/
def fine_ff8080817321d556017336bd69571228 := inBand 50000000 100000000
theorem rule_ff8080817321d556017336bd69571228 (fen : Nat) :
    fine_ff8080817321d556017336bd69571228 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8080817321d556017336bd69571228 49999999, fine_ff8080817321d556017336bd69571228 50000000, fine_ff8080817321d556017336bd69571228 100000000, fine_ff8080817321d556017336bd69571228 100000001) =
    (false, true, true, false) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文
第二十五条　违反本条例第十六条第一项至第四项规定，实施损害古银杏树行为的，由古银杏树主管部门进行批评教育，责令限期改正；情节轻微的，处100元以上1千元以下罚款；造成三级保护古银杏树严重损害的，每棵处1千元以上1万元以下罚款；造成二级保护古银杏树严重损害的，每棵处5千元以上2万元以下罚款；造成一级保护古银杏树严重损害的，每棵处1万元以上3万元以下罚款；造成古银杏树死亡的，每棵处3万元以上8万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff80818187c29b5001882894540c1eab := inBand 1000000 3000000
theorem rule_ff80818187c29b5001882894540c1eab (fen : Nat) :
    fine_ff80818187c29b5001882894540c1eab fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818187c29b5001882894540c1eab 999999, fine_ff80818187c29b5001882894540c1eab 1000000, fine_ff80818187c29b5001882894540c1eab 3000000, fine_ff80818187c29b5001882894540c1eab 3000001) =
    (false, true, true, false) := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文
第二十五条　违反本条例第十二条规定的，按下列规定处理：
（一）设置畜禽养殖场、养殖小区的，由生态环境部门责令停止违法行为，报经同级人民政府批准，责令拆除或者关闭，并处十万元以上三十万元以下的罚款；造成严重后果的，并处三十万元以上五十万元以下的罚款；
（二）修建坟墓的，由民政部门责令停止违法行为，限期改正；
（三）丢弃或者掩埋动物尸体的，由动物卫生监督部门责令无害化处理，所需处理费用由违法行为人承担，可以处二百元以上一千元以下的罚款；情节严重的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8081819ff54a6401a032af29bf2887 := inBand 100000 300000
theorem rule_ff8081819ff54a6401a032af29bf2887 (fen : Nat) :
    fine_ff8081819ff54a6401a032af29bf2887 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819ff54a6401a032af29bf2887 99999, fine_ff8081819ff54a6401a032af29bf2887 100000, fine_ff8081819ff54a6401a032af29bf2887 300000, fine_ff8081819ff54a6401a032af29bf2887 300001) =
    (false, true, true, false) := by decide

/- 《随州市城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885
原文
第十三条　非法经由道路运输烟花爆竹的，由公安机关依法予以处罚。
携带烟花爆竹搭乘公共交通工具的，由公安机关没收烟花爆竹，并处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff8081819ff54a6401a032aef0942885 := inBand 50000 100000
theorem rule_ff8081819ff54a6401a032aef0942885 (fen : Nat) :
    fine_ff8081819ff54a6401a032aef0942885 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a032aef0942885 49999, fine_ff8081819ff54a6401a032aef0942885 50000, fine_ff8081819ff54a6401a032aef0942885 100000, fine_ff8081819ff54a6401a032aef0942885 100001) =
    (false, true, true, false) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文
第四十九条　违反本条例第二十五条第四款规定，在河道内清洗机动车的，由生态环境主管部门责令停止违法行为，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181927f093101941bf3add07128 := inBand 5000 20000
theorem rule_ff808181927f093101941bf3add07128 (fen : Nat) :
    fine_ff808181927f093101941bf3add07128 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181927f093101941bf3add07128 4999, fine_ff808181927f093101941bf3add07128 5000, fine_ff808181927f093101941bf3add07128 20000, fine_ff808181927f093101941bf3add07128 20001) =
    (false, true, true, false) := by decide

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文
第四十条　违反本条例第二十九条规定，互联网租赁车辆经营企业未落实管理责任，车辆乱停乱放较为严重的，城市管理执法部门可以约谈企业负责人，责令限期改正；逾期不改正的，可以处两千元以上一万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def fine_ff808181809e22720180a7f69b5048c3 := inBand 200000 1000000
theorem rule_ff808181809e22720180a7f69b5048c3 (fen : Nat) :
    fine_ff808181809e22720180a7f69b5048c3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181809e22720180a7f69b5048c3 199999, fine_ff808181809e22720180a7f69b5048c3 200000, fine_ff808181809e22720180a7f69b5048c3 1000000, fine_ff808181809e22720180a7f69b5048c3 1000001) =
    (false, true, true, false) := by decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文
第二十四条　违反本条例第十一条规定，进行建设工程，其工程设计方案未经文化和旅游部门同意、报自然资源和规划部门批准，对遗址历史风貌造成破坏的，由文化和旅游部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a032ae981d2880 := inBand 5000000 50000000
theorem rule_ff8081819ff54a6401a032ae981d2880 (fen : Nat) :
    fine_ff8081819ff54a6401a032ae981d2880 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a032ae981d2880 4999999, fine_ff8081819ff54a6401a032ae981d2880 5000000, fine_ff8081819ff54a6401a032ae981d2880 50000000, fine_ff8081819ff54a6401a032ae981d2880 50000001) =
    (false, true, true, false) := by decide

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文
第三十四条　违反本条例第二十七条规定的，按下列规定处理：
（一）擅自设置固定或者可移动障碍物的，由公安机关交通管理部门和城市管理执法部门，依照各自管理权限，责令停止违法行为，并处500元以上1000元以下的罚款；
（二）擅自占用、设置、撤除道路停车泊位的，由公安机关交通管理部门和城市管理执法部门，依照各自管理权限，责令限期改正；拒不改正的，按照有关法律规定强制执行，并处500元以上1000元以下的罚款；
（三）擅自挪移、破坏或者拆除道路停车电子收费的设备设施的，由城市管理执法部门责令恢复原状，并处200元以上500元以下的罚款。
罚款区间 · 「200元以上500元以下的罚款」
-/
def fine_2c90e5b96c128b4c016c1db969e70039 := inBand 20000 50000
theorem rule_2c90e5b96c128b4c016c1db969e70039 (fen : Nat) :
    fine_2c90e5b96c128b4c016c1db969e70039 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c1db969e70039 19999, fine_2c90e5b96c128b4c016c1db969e70039 20000, fine_2c90e5b96c128b4c016c1db969e70039 50000, fine_2c90e5b96c128b4c016c1db969e70039 50001) =
    (false, true, true, false) := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文
第二十二条　违反本条例第十条规定，采矿权人未按照规定计提矿山生态修复基金的，由自然资源和城乡建设部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a032af73f7288f := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a032af73f7288f (fen : Nat) :
    fine_ff8081819ff54a6401a032af73f7288f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a032af73f7288f 999999, fine_ff8081819ff54a6401a032af73f7288f 1000000, fine_ff8081819ff54a6401a032af73f7288f 3000000, fine_ff8081819ff54a6401a032af73f7288f 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
