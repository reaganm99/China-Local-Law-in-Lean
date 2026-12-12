import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文
第二十三条　乡村建房承建方有下列行为之一的，依法责令限期整改；情节严重的，可以对承建方处以两千元以上五千元以下的罚款；造成损失的，依法赔偿损失；构成犯罪的，依法移送司法机关处理：
（一）无图施工、不按设计图纸施工或者擅自变更设计图纸的；
（二）不按有关技术规定施工或者使用不符合工程质量要求的建筑材料和建筑构件的。
罚款区间 · 「两千元以上五千元以下的罚款」
-/
def fine_2c90e5ba6e2138c7016e44c4a5fc02f8 := inBand 200000 500000
theorem rule_2c90e5ba6e2138c7016e44c4a5fc02f8 (fen : Nat) :
    fine_2c90e5ba6e2138c7016e44c4a5fc02f8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_2c90e5ba6e2138c7016e44c4a5fc02f8 199999, fine_2c90e5ba6e2138c7016e44c4a5fc02f8 200000, fine_2c90e5ba6e2138c7016e44c4a5fc02f8 500000, fine_2c90e5ba6e2138c7016e44c4a5fc02f8 500001) =
    (false, true, true, false) := by decide

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文
第十条　违反本规定第七条第六项、第七项规定，恶意驱赶或者实施其他严重干扰候鸟正常迁飞、栖息行为的，擅自占用、移动候鸟保护设备设施的，由县（市、区）人民政府林业行政主管部门责令改正、恢复原状，并处二百元以上二千元以下的罚款。
违反本规定的行为，法律法规已有处罚规定的，从其规定。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff808181927f0931019449cbd2d90ff3 := inBand 20000 200000
theorem rule_ff808181927f0931019449cbd2d90ff3 (fen : Nat) :
    fine_ff808181927f0931019449cbd2d90ff3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181927f0931019449cbd2d90ff3 19999, fine_ff808181927f0931019449cbd2d90ff3 20000, fine_ff808181927f0931019449cbd2d90ff3 200000, fine_ff808181927f0931019449cbd2d90ff3 200001) =
    (false, true, true, false) := by decide

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文
第二十四条　违反本条例第十六条规定的，由城市管理主管部门责令限期退还、恢复原状，可以并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a060f7ff9a4472 := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a060f7ff9a4472 (fen : Nat) :
    fine_ff8081819ff54a6401a060f7ff9a4472 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a060f7ff9a4472 2999999, fine_ff8081819ff54a6401a060f7ff9a4472 3000000, fine_ff8081819ff54a6401a060f7ff9a4472 10000000, fine_ff8081819ff54a6401a060f7ff9a4472 10000001) =
    (false, true, true, false) := by decide

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文
第十四条　古树名木死亡的，养护责任人应当及时报告县（区）古树名木行政主管部门，县（区）古树名木行政主管部门应当自接到报告之日起十个工作日内组织人员进行核实，查明原因，明确责任。确认已死亡的，予以注销，并报上级古树名木行政主管部门备案。
具有重要历史价值或者重要纪念意义的古树名木死亡，经古树名木行政主管部门确认后，可以由有关管理单位采取措施消除安全隐患后保留原貌，继续加以保护。
死亡的古树名木未经古树名木行政主管部门核实注销的，任何单位和个人不得擅自处理。
期限余量 · 「自接到报告之日起十个工作日内」
-/
def left_ff80808175265dd40176a786a1b42644 := remaining .workday 10
theorem rule_ff80808175265dd40176a786a1b42644 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176a786a1b42644 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808175265dd40176a786a1b42644 .workday 9, left_ff80808175265dd40176a786a1b42644 .workday 10, left_ff80808175265dd40176a786a1b42644 .workday 11, left_ff80808175265dd40176a786a1b42644 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文
第二十五条　农贸市场开办者违反本条例第十三条第二项至第五项规定，有下列情形之一的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处五千元以上三万元以下罚款：
（一）未按照食品安全管理、摊位划定的要求设置交易区，未按照食品、食用农产品类别实行分区销售的；
（二）未制定食品安全管理制度、食品安全事故处置预案，未按要求配备食品安全管理人员、专业技术人员的；
（三）未在醒目位置设置公示栏，及时公布食品安全管理制度、食品安全管理人员、食用农产品样品检验结果、不合格食用农产品处理结果、投诉举报电话等信息的；
（四）未查验并留存场内经营者的相关证照信息以及食用农产品、食品的合格证明、产地证明或者购货凭证，未进行抽样检验或者快速检测，允许无法提供食用农产品产地证明或者购货凭证、合格证明文件的经营者入场销售的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081817d283644017d310bc5d11796 := inBand 500000 3000000
theorem rule_ff8081817d283644017d310bc5d11796 (fen : Nat) :
    fine_ff8081817d283644017d310bc5d11796 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817d283644017d310bc5d11796 499999, fine_ff8081817d283644017d310bc5d11796 500000, fine_ff8081817d283644017d310bc5d11796 3000000, fine_ff8081817d283644017d310bc5d11796 3000001) =
    (false, true, true, false) := by decide

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文
第三十七条　违反本条例第十六条第一款规定的，责令停止违法行为、限期清理、拆除或者采取其他补救措施，并可处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a060f7ffa04473 := inBand 100000 500000
theorem rule_ff8081819ff54a6401a060f7ffa04473 (fen : Nat) :
    fine_ff8081819ff54a6401a060f7ffa04473 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a060f7ffa04473 99999, fine_ff8081819ff54a6401a060f7ffa04473 100000, fine_ff8081819ff54a6401a060f7ffa04473 500000, fine_ff8081819ff54a6401a060f7ffa04473 500001) =
    (false, true, true, false) := by decide

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文
第九条　违反本规定第六条第三项规定，由文物行政主管部门给予警告，造成严重后果的，处三千元以上二万元以下罚款。
违反本规定第七条第一项规定，由文物行政主管部门责令改正，给予警告，可以并处二百元以下罚款。
违反本规定第七条第二项、第三项、第四项、第五项规定，由公安机关或者文物行政主管部门责令改正，给予警告，处一百元以上五百元以下罚款。
公民、法人或者其他组织违反本规定，造成摩崖石刻灭失、损毁的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
违反本规定的行为，法律法规已有处罚规定的，从其规定。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181907350630190821d70ec401d := inBand 10000 50000
theorem rule_ff808181907350630190821d70ec401d (fen : Nat) :
    fine_ff808181907350630190821d70ec401d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181907350630190821d70ec401d 9999, fine_ff808181907350630190821d70ec401d 10000, fine_ff808181907350630190821d70ec401d 50000, fine_ff808181907350630190821d70ec401d 50001) =
    (false, true, true, false) := by decide

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文
第三十八条　违反本条例第二十三条第九项的规定，互联网共享交通工具运营企业向社会投放共享交通工具未有效履行管理职责，影响道路交通秩序和城市管理秩序的，由公安机关交通管理部门或者城市管理行政主管部门在各自的职权范围责令其改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181831d241801833ef046bd36b6 := inBand 200000 500000
theorem rule_ff808181831d241801833ef046bd36b6 (fen : Nat) :
    fine_ff808181831d241801833ef046bd36b6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181831d241801833ef046bd36b6 199999, fine_ff808181831d241801833ef046bd36b6 200000, fine_ff808181831d241801833ef046bd36b6 500000, fine_ff808181831d241801833ef046bd36b6 500001) =
    (false, true, true, false) := by decide

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
原文
第十条　任何单位和个人违反本规定，森林防火期内，未经批准擅自在森林防火区内野外用火，未引起森林火灾的，由乡（镇）人民政府和街道办事处责令停止违法行为，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人处二千元以上三千元以下罚款，对单位处三万元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818c24df58018cfcf6f5a0572a := inBand 1000000 3000000
theorem rule_ff8081818c24df58018cfcf6f5a0572a (fen : Nat) :
    fine_ff8081818c24df58018cfcf6f5a0572a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24df58018cfcf6f5a0572a 999999, fine_ff8081818c24df58018cfcf6f5a0572a 1000000, fine_ff8081818c24df58018cfcf6f5a0572a 3000000, fine_ff8081818c24df58018cfcf6f5a0572a 3000001) =
    (false, true, true, false) := by decide

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文
第二十七条　违反本条例第十五条规定，管理责任人未按照要求设置生活垃圾分类投放容器和投放点的，由城市管理和综合执法部门责令限期改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a0610d560905c4 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a0610d560905c4 (fen : Nat) :
    fine_ff8081819ff541ea01a0610d560905c4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0610d560905c4 99999, fine_ff8081819ff541ea01a0610d560905c4 100000, fine_ff8081819ff541ea01a0610d560905c4 1000000, fine_ff8081819ff541ea01a0610d560905c4 1000001) =
    (false, true, true, false) := by decide

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文
第十条　违反本规定第九条第一款第三项，携带电动自行车或者其蓄电池进入城镇居民住宅区电梯轿厢的，由消防救援机构予以警告，责令立即改正；拒不改正的，对经营性单位并处二千元以上一万元以下罚款，对非经营性单位并处五百元以上一千元以下罚款，对个人并处一百元以上五百元以下罚款。
违反本规定第九条第一款第五项，在居民自建房的经营性室内场所为电动自行车或者其蓄电池充电的，由消防救援机构予以警告，责令立即改正；拒不改正的，对经营性单位并处二千元以上一万元以下罚款，对个人并处一百元以上五百元以下罚款。
消防救援机构应当会同公安、住房和城乡建设、城市管理、自然资源、市场监督、应急管理等部门建立执法联动机制，开展电动自行车消防安全监督检查和联合执法，及时发现和查处违法行为。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081819a7c98d2019a9625fe0a456c := inBand 50000 100000
theorem rule_ff8081819a7c98d2019a9625fe0a456c (fen : Nat) :
    fine_ff8081819a7c98d2019a9625fe0a456c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819a7c98d2019a9625fe0a456c 49999, fine_ff8081819a7c98d2019a9625fe0a456c 50000, fine_ff8081819a7c98d2019a9625fe0a456c 100000, fine_ff8081819a7c98d2019a9625fe0a456c 100001) =
    (false, true, true, false) := by decide

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文
第十一条　违反本规定第八条第二款规定，损毁、涂改或者擅自移动保护区域的地理界标、警示标志、隔离防护设施的，责令改正；情节严重的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a060f7ffce7530 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a060f7ffce7530 (fen : Nat) :
    fine_ff8081819ff54ab801a060f7ffce7530 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a060f7ffce7530 99999, fine_ff8081819ff54ab801a060f7ffce7530 100000, fine_ff8081819ff54ab801a060f7ffce7530 500000, fine_ff8081819ff54ab801a060f7ffce7530 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
