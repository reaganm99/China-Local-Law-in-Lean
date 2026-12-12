import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文
第三十一条　保护规划报送批准前，组织编制机关应当依法公示保护规划草案，并采取论证会、听证会等方式征求有关部门、专家委员会和社会公众的意见，公示时间不得少于三十日。
保护规划应当自批准之日起三十日内，在政府网站和主要新闻媒体上公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081817dc68c03017dda8a324c1dd8 := remaining .day 30
theorem rule_ff8081817dc68c03017dda8a324c1dd8 (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017dda8a324c1dd8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817dc68c03017dda8a324c1dd8 .day 29, left_ff8081817dc68c03017dda8a324c1dd8 .day 30, left_ff8081817dc68c03017dda8a324c1dd8 .day 31, left_ff8081817dc68c03017dda8a324c1dd8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文
第二十八条　违反本条例第十三条第三款规定，擅自在农贸市场设立活禽宰杀点的，由农业农村部门责令改正；拒不改正的，对市场开办者处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80818199e72aa4019a24c488437bbf := inBand 300000 3000000
theorem rule_ff80818199e72aa4019a24c488437bbf (fen : Nat) :
    fine_ff80818199e72aa4019a24c488437bbf fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80818199e72aa4019a24c488437bbf 299999, fine_ff80818199e72aa4019a24c488437bbf 300000, fine_ff80818199e72aa4019a24c488437bbf 3000000, fine_ff80818199e72aa4019a24c488437bbf 3000001) =
    (false, true, true, false) := by decide

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文
第五十九条　违反本条例第二十三条规定，户外广告设置期满未拆除的，责令限期拆除；逾期未拆除的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebc0e1646339c := inBand 200000 1000000
theorem rule_ff8080816eb1afb8016ebc0e1646339c (fen : Nat) :
    fine_ff8080816eb1afb8016ebc0e1646339c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebc0e1646339c 199999, fine_ff8080816eb1afb8016ebc0e1646339c 200000, fine_ff8080816eb1afb8016ebc0e1646339c 1000000, fine_ff8080816eb1afb8016ebc0e1646339c 1000001) =
    (false, true, true, false) := by decide

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文
第四十六条　违反本条例第四十条规定，有下列情形之一的，由公安机关交通管理部门予以处罚：
（一）驾驶和乘坐摩托车、电动自行车时，未按照规定佩戴安全头盔的，处二十元以上五十元以下罚款；
（二）对摩托车、电动自行车加装遮阳伞、雨棚等妨碍安全行车装置的，责令改正，并处三十元罚款；
（三）驾驶非机动车逆向行驶、闯红灯的，处三十元罚款；经劝导仍不改正的，处五十元罚款；拒绝接受罚款处罚的，可以扣留其非机动车；
（四）将机动车停放在道路、公共区域内的免费停车泊位超过二十日的，责令其驶离；经催告后仍未驶离的，公安机关交通管理部门可以将机动车拖移至指定地点，并处二百元罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80808175265dd4017563edbf4f2e13 := inBand 2000 5000
theorem rule_ff80808175265dd4017563edbf4f2e13 (fen : Nat) :
    fine_ff80808175265dd4017563edbf4f2e13 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80808175265dd4017563edbf4f2e13 1999, fine_ff80808175265dd4017563edbf4f2e13 2000, fine_ff80808175265dd4017563edbf4f2e13 5000, fine_ff80808175265dd4017563edbf4f2e13 5001) =
    (false, true, true, false) := by decide

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文
第三十一条　违反本条例第二十一条第二款规定，损坏或者擅自移动海绵城市设施警示标识标牌的，由城市管理部门或者其他有关部门按照职责分工责令限期改正，处二百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十二条第一款规定，擅自挖掘、拆除、改动、占用海绵城市设施的，由城市管理部门或者其他有关部门按照职责分工责令限期改正，并依法给予处罚；造成损失的，依法承担赔偿责任。
违反本条例第二十五条第三款规定，侵占、非法损毁海绵城市设施配套监测设备的，由城市管理部门或者其他有关部门按照职责分工责令限期改正，处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818364d9f601837cc97a1c33b8 := inBand 2000000 10000000
theorem rule_ff8081818364d9f601837cc97a1c33b8 (fen : Nat) :
    fine_ff8081818364d9f601837cc97a1c33b8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818364d9f601837cc97a1c33b8 1999999, fine_ff8081818364d9f601837cc97a1c33b8 2000000, fine_ff8081818364d9f601837cc97a1c33b8 10000000, fine_ff8081818364d9f601837cc97a1c33b8 10000001) =
    (false, true, true, false) := by decide

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文
第十一条　业主委员会应当在街道办事处（乡镇人民政府）的指导下，自选举产生之日起七日内召开首次会议，推选业主委员会主任。
鼓励、引导物业服务区域内具有业主身份的中国共产党基层党组织负责人通过法定程序担任业主委员会主任。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff8081818ba42296018ba789a2920aeb := remaining .day 7
theorem rule_ff8081818ba42296018ba789a2920aeb (used : Nat) :
    (∃ r : Int, left_ff8081818ba42296018ba789a2920aeb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818ba42296018ba789a2920aeb .day 6, left_ff8081818ba42296018ba789a2920aeb .day 7, left_ff8081818ba42296018ba789a2920aeb .day 8, left_ff8081818ba42296018ba789a2920aeb .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文
第三十七条　违反本条例第十四条第一款规定，生活垃圾分类管理责任人不履职或者不正确履职的，由县（区）人民政府环境卫生主管部门责令改正；逾期未改正的，予以通报批评，并处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a04244f0420c47 := inBand 100000 200000
theorem rule_ff8081819ff54a6401a04244f0420c47 (fen : Nat) :
    fine_ff8081819ff54a6401a04244f0420c47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a04244f0420c47 99999, fine_ff8081819ff54a6401a04244f0420c47 100000, fine_ff8081819ff54a6401a04244f0420c47 200000, fine_ff8081819ff54a6401a04244f0420c47 200001) =
    (false, true, true, false) := by decide

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文
第四十六条　违反本条例第十八条规定，未经批准，对进入名录且未确定为文物保护单位或者文物点的老窖池、老作坊和储酒空间进行修缮、改建和扩建的，对进入名录且未确定为文物保护单位或者文物点的老窖池、老作坊进行迁移的，由市、县（区）人民政府文化主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5b965c6ae130166bf01cd9c0a37 := inBand 1000000 5000000
theorem rule_2c90e5b965c6ae130166bf01cd9c0a37 (fen : Nat) :
    fine_2c90e5b965c6ae130166bf01cd9c0a37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b965c6ae130166bf01cd9c0a37 999999, fine_2c90e5b965c6ae130166bf01cd9c0a37 1000000, fine_2c90e5b965c6ae130166bf01cd9c0a37 5000000, fine_2c90e5b965c6ae130166bf01cd9c0a37 5000001) =
    (false, true, true, false) := by decide

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文
第二十二条　查处在建的违法建设，查处机关应当自发现违法建设之日起三十日内作出行政处理决定；案情重大或者复杂的，经本机关负责人批准，可以适当延期，但延长期限最长不得超过六十日。
查处已经建成的违法建（构）筑物，查处机关应当自发现违法建（构）筑物之日起六十日内作出行政处理决定；案情重大或者复杂的，经本机关负责人批准，可以适当延期，但延长期限最长不得超过九十日。
查处违法建设需要进行鉴定或者检测的,鉴定和检测的时间除外。
期限余量 · 「自发现违法建设之日起三十日内」
-/
def left_4028abcc612777930161282bc0616ec5 := remaining .day 30
theorem rule_4028abcc612777930161282bc0616ec5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282bc0616ec5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282bc0616ec5 .day 29, left_4028abcc612777930161282bc0616ec5 .day 30, left_4028abcc612777930161282bc0616ec5 .day 31, left_4028abcc612777930161282bc0616ec5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
