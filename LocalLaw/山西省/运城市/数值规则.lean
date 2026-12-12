import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文
第十五条　违反本条例第十条的规定，工程设计方案未经批准擅自开工建设，破坏关圣文化建筑群历史风貌，可采取补救措施的，由市文物行政主管部门处五万元以上二十万元以下的罚款；不能采取补救措施的，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_4028abcc612777930161281990755a6c := inBand 20000000 50000000
theorem rule_4028abcc612777930161281990755a6c (fen : Nat) :
    fine_4028abcc612777930161281990755a6c fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_4028abcc612777930161281990755a6c 19999999, fine_4028abcc612777930161281990755a6c 20000000, fine_4028abcc612777930161281990755a6c 50000000, fine_4028abcc612777930161281990755a6c 50000001) =
    (false, true, true, false) := by decide

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文
第三十四条　违反本办法第九条第二款和第三款规定，集贸市场和经营者未设置或者配置垃圾收集容器的，由县（市、区）人民政府住房和城乡建设主管部门给予警告，并责令限期改正；拒不改正的，对单位处一千元以上五千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181a1440bbc01a181b436841fef := inBand 100000 500000
theorem rule_ff808181a1440bbc01a181b436841fef (fen : Nat) :
    fine_ff808181a1440bbc01a181b436841fef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a1440bbc01a181b436841fef 99999, fine_ff808181a1440bbc01a181b436841fef 100000, fine_ff808181a1440bbc01a181b436841fef 500000, fine_ff808181a1440bbc01a181b436841fef 500001) =
    (false, true, true, false) := by decide

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文
第二十九条　违反本条例第二十一条规定的，由市、县（市、区）人民政府环境卫生主管部门责令改正，并按照下列规定予以罚款:
1.  未按照规定的时间和路线行驶的，处每车次五百元以上二千元以下的罚款；
2.  将建筑垃圾运输至未获得城市建筑垃圾处理相关核准的消纳场、资源化利用场的，处一万元以上五万元以下的罚款；
3.  未采取密闭措施运输建筑垃圾的，处每车次二百元以上一千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817f420ac8017f62138141099e := inBand 1000000 5000000
theorem rule_ff8081817f420ac8017f62138141099e (fen : Nat) :
    fine_ff8081817f420ac8017f62138141099e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817f420ac8017f62138141099e 999999, fine_ff8081817f420ac8017f62138141099e 1000000, fine_ff8081817f420ac8017f62138141099e 5000000, fine_ff8081817f420ac8017f62138141099e 5000001) =
    (false, true, true, false) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文
第三十一条　违反本条例第十九条规定，生活垃圾填埋场和建筑垃圾消纳场未实施分区作业、采取抑尘措施并设置车辆清洗设施的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808081713927d1017180bbec2656b2 := inBand 1000000 10000000
theorem rule_ff808081713927d1017180bbec2656b2 (fen : Nat) :
    fine_ff808081713927d1017180bbec2656b2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081713927d1017180bbec2656b2 999999, fine_ff808081713927d1017180bbec2656b2 1000000, fine_ff808081713927d1017180bbec2656b2 10000000, fine_ff808081713927d1017180bbec2656b2 10000001) =
    (false, true, true, false) := by decide

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文
第二十五条　单位违反本条例第二十三条规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行；
（三）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距。
个人有前款行为之一的，由消防救援机构处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818197ef4c3f0197f89cfc6a25d5 := inBand 500000 5000000
theorem rule_ff80818197ef4c3f0197f89cfc6a25d5 (fen : Nat) :
    fine_ff80818197ef4c3f0197f89cfc6a25d5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818197ef4c3f0197f89cfc6a25d5 499999, fine_ff80818197ef4c3f0197f89cfc6a25d5 500000, fine_ff80818197ef4c3f0197f89cfc6a25d5 5000000, fine_ff80818197ef4c3f0197f89cfc6a25d5 5000001) =
    (false, true, true, false) := by decide

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文
第十五条　公共停车场经营管理者应当自停车场投入使用之日起十五日内，报公安机关交通管理部门备案，并提供以下资料：
（一）营业执照、不动产权属证明和经营管理者身份证明；
（二）公共停车场设计方案；
（三）经营、服务、安全管理制度和突发事件应急预案；
（四）其他法律、法规规定的资料。
备案事项发生变更的，经营管理者应当自变更之日起十日内向公安机关交通管理部门重新备案。
期限余量 · 「自停车场投入使用之日起十五日内」
-/
def left_ff8081817f3b9178017f621893413e22 := remaining .day 15
theorem rule_ff8081817f3b9178017f621893413e22 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f621893413e22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817f3b9178017f621893413e22 .day 14, left_ff8081817f3b9178017f621893413e22 .day 15, left_ff8081817f3b9178017f621893413e22 .day 16, left_ff8081817f3b9178017f621893413e22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文
第三十六条　违反本条例第二十二条规定，建设项目未编制水土保持方案施工的，由流域内县（市、区）人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_2c90e5ba692e7f820169dbf9a1fd6e10 := inBand 5000000 50000000
theorem rule_2c90e5ba692e7f820169dbf9a1fd6e10 (fen : Nat) :
    fine_2c90e5ba692e7f820169dbf9a1fd6e10 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5ba692e7f820169dbf9a1fd6e10 4999999, fine_2c90e5ba692e7f820169dbf9a1fd6e10 5000000, fine_2c90e5ba692e7f820169dbf9a1fd6e10 50000000, fine_2c90e5ba692e7f820169dbf9a1fd6e10 50000001) =
    (false, true, true, false) := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文
第十二条　电动自行车经公安机关交通管理部门登记，并取得电动自行车号牌后，方可上道路行驶。
新购买的电动自行车，自购车之日起三十日内可以凭购车凭证临时通行。
期限余量 · 「自购车之日起三十日内」
-/
def left_ff808181927f0e7b019305b2a8ac1604 := remaining .day 30
theorem rule_ff808181927f0e7b019305b2a8ac1604 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019305b2a8ac1604 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b019305b2a8ac1604 .day 29, left_ff808181927f0e7b019305b2a8ac1604 .day 30, left_ff808181927f0e7b019305b2a8ac1604 .day 31, left_ff808181927f0e7b019305b2a8ac1604 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文
第二十条　电梯使用单位应当自电梯投入使用前或者投入使用后三十日内，依法办理使用登记，取得使用登记证书。
电梯使用单位发生变更的，应当自变更之日起三十日内，向原登记机关申请办理变更登记。
电梯报废的，电梯使用单位应当自报废之日起三十日内，向原登记机关申请办理使用登记证书注销手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081819e48b44c019e872ba75944d8 := remaining .day 30
theorem rule_ff8081819e48b44c019e872ba75944d8 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019e872ba75944d8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b44c019e872ba75944d8 .day 29, left_ff8081819e48b44c019e872ba75944d8 .day 30, left_ff8081819e48b44c019e872ba75944d8 .day 31, left_ff8081819e48b44c019e872ba75944d8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文
第二十四条　未经批准擅自修复、复制、拓印、拍摄盐湖保护范围内珍贵石刻文物的，由文物所在地的县（区）人民政府文物主管部门给予警告；造成严重后果的，处二千元以上二万元以下的罚款；对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80808177e75f8801780182dce11e26 := inBand 200000 2000000
theorem rule_ff80808177e75f8801780182dce11e26 (fen : Nat) :
    fine_ff80808177e75f8801780182dce11e26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808177e75f8801780182dce11e26 199999, fine_ff80808177e75f8801780182dce11e26 200000, fine_ff80808177e75f8801780182dce11e26 2000000, fine_ff80808177e75f8801780182dce11e26 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
