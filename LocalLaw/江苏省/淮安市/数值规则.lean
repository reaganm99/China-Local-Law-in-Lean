import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文
第三十二条　违反本条例第二十八条第三款规定，农药销售者和农药包装废弃物回收站（点）未按照规定建立农药包装废弃物回收台账的，由农业农村部门责令改正；拒不改正或者情节严重的，可以处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0843bd84b2fbf := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a0843bd84b2fbf (fen : Nat) :
    fine_ff8081819ff541ea01a0843bd84b2fbf fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0843bd84b2fbf 199999, fine_ff8081819ff541ea01a0843bd84b2fbf 200000, fine_ff8081819ff541ea01a0843bd84b2fbf 2000000, fine_ff8081819ff541ea01a0843bd84b2fbf 2000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文
第八条　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
电动自行车使用人有本条例第五条第二款第一项至第三项行为之一的，由消防救援机构依法处理。
住宅小区电动自行车集中充电安全管理责任人未履行本条例第六条第二款规定责任的，由消防救援机构责令改正；拒不改正的，处五百元以上二千元以下罚款。
住宅小区电动自行车集中充电设施运营主体违反本条例第七条规定，未定期维护保养充电设施或者未及时消除充电安全隐患的，由消防救援机构责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f12760192b328f11319e4 := inBand 100000 500000
theorem rule_ff808181927f12760192b328f11319e4 (fen : Nat) :
    fine_ff808181927f12760192b328f11319e4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760192b328f11319e4 99999, fine_ff808181927f12760192b328f11319e4 100000, fine_ff808181927f12760192b328f11319e4 500000, fine_ff808181927f12760192b328f11319e4 500001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第五十一条　物业服务企业应当自物业服务合同签订之日起三十日内，将物业服务合同报物业所在地县（区）物业管理主管部门、街道办事处（镇人民政府）备案。
物业服务企业应当将物业服务合同的主要内容在住宅物业管理区域内显著位置长期公示。
期限余量 · 「自物业服务合同签订之日起三十日内」
-/
def left_ff8081817e00906b017e0aa1bc9027df := remaining .day 30
theorem rule_ff8081817e00906b017e0aa1bc9027df (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0aa1bc9027df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e00906b017e0aa1bc9027df .day 29, left_ff8081817e00906b017e0aa1bc9027df .day 30, left_ff8081817e00906b017e0aa1bc9027df .day 31, left_ff8081817e00906b017e0aa1bc9027df .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第十六条　住宅电梯使用单位为物业服务企业的，应当遵守下列规定：
（一）在物业服务合同中约定住宅电梯安全使用管理方面的权利和义务；
（二）自住宅电梯维护保养合同签订之日起十日内，在物业管理区域显著位置公布维护保养单位办公场所、负责人以及作业人员姓名、联系方式等信息；
（三）在物业管理区域显著位置及时公开电梯安全管理的相关记录，每年公布一次电梯相关费用的收支情况；
（四）物业服务企业不再作为物业管理区域住宅电梯使用单位时，应当按照规定向变更后的住宅电梯使用单位移交完整的电梯安全技术档案等相关资料。
期限余量 · 「自住宅电梯维护保养合同签订之日起十日内」
-/
def left_ff80808176d5cbce0176d69b7f8302de := remaining .day 10
theorem rule_ff80808176d5cbce0176d69b7f8302de (used : Nat) :
    (∃ r : Int, left_ff80808176d5cbce0176d69b7f8302de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808176d5cbce0176d69b7f8302de .day 9, left_ff80808176d5cbce0176d69b7f8302de .day 10, left_ff80808176d5cbce0176d69b7f8302de .day 11, left_ff80808176d5cbce0176d69b7f8302de .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文
第二十二条　专用停车场由所有权人、使用权人自行维护和管理，或者委托他人进行维护和管理。
管理者应当制定和落实车辆停放、安全保卫、消防管理、应急处置等管理制度。
鼓励专用停车场在满足本单位停车需求的前提下，向公众开放，提供停车服务。
机关、企事业单位专用停车场向公众提供有偿停车服务的，参照本条例关于经营性公共停车场的规定执行。
住宅物业管理区域专用停车场向公众提供有偿停车服务的，其经营管理者应当自向公众提供有偿停车服务之日起十五日内书面告知城市管理部门。
期限余量 · 「自向公众提供有偿停车服务之日起十五日内」
-/
def left_ff8081817cbae2b2017cc62322173fa4 := remaining .day 15
theorem rule_ff8081817cbae2b2017cc62322173fa4 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae2b2017cc62322173fa4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817cbae2b2017cc62322173fa4 .day 14, left_ff8081817cbae2b2017cc62322173fa4 .day 15, left_ff8081817cbae2b2017cc62322173fa4 .day 16, left_ff8081817cbae2b2017cc62322173fa4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文
第二十二条　违反本条例第十七条第四项规定，场内经营者销售直接入口食品、熟食制品未配备防尘、防蝇、防鼠、防虫设施设备的，由市场监督管理部门责令改正；拒不改正的，处五十元以上五百元以下罚款；情节严重的，责令停业。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8081818180a12d0181939ecc0e1fe2 := inBand 5000 50000
theorem rule_ff8081818180a12d0181939ecc0e1fe2 (fen : Nat) :
    fine_ff8081818180a12d0181939ecc0e1fe2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081818180a12d0181939ecc0e1fe2 4999, fine_ff8081818180a12d0181939ecc0e1fe2 5000, fine_ff8081818180a12d0181939ecc0e1fe2 50000, fine_ff8081818180a12d0181939ecc0e1fe2 50001) =
    (false, true, true, false) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文
第五十三条　常务委员会对地方性法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff8081818f19d3bc018f61dd751b5e28 := remaining .day 30
theorem rule_ff8081818f19d3bc018f61dd751b5e28 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f61dd751b5e28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f61dd751b5e28 .day 29, left_ff8081818f19d3bc018f61dd751b5e28 .day 30, left_ff8081818f19d3bc018f61dd751b5e28 .day 31, left_ff8081818f19d3bc018f61dd751b5e28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文
第三十七条　违反本条例第二十四条规定，擅自取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处以二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0843ae0240805 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a0843ae0240805 (fen : Nat) :
    fine_ff8081819ff54a6401a0843ae0240805 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0843ae0240805 1999999, fine_ff8081819ff54a6401a0843ae0240805 2000000, fine_ff8081819ff54a6401a0843ae0240805 10000000, fine_ff8081819ff54a6401a0843ae0240805 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文
第三十六条　违反本条例第二十五条第一项、第二项规定，刻画、涂写纪念设施，或者在纪念设施上擅自张挂、张贴宣传品的，由城市管理部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff80818199e72c4f019a56ec663320ca := inBand 10000 100000
theorem rule_ff80818199e72c4f019a56ec663320ca (fen : Nat) :
    fine_ff80818199e72c4f019a56ec663320ca fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff80818199e72c4f019a56ec663320ca 9999, fine_ff80818199e72c4f019a56ec663320ca 10000, fine_ff80818199e72c4f019a56ec663320ca 100000, fine_ff80818199e72c4f019a56ec663320ca 100001) =
    (false, true, true, false) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第四十二条　违反本条例第三十条第二款规定，地下管线建设单位、地下管线使用单位对废弃的输送危险化学品地下管道，未落实安全防范措施的，由负有安全生产监督管理职责的相关主管部门责令限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff80818182ee3a4d0182f19960470687 := inBand 5000000 10000000
theorem rule_ff80818182ee3a4d0182f19960470687 (fen : Nat) :
    fine_ff80818182ee3a4d0182f19960470687 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818182ee3a4d0182f19960470687 4999999, fine_ff80818182ee3a4d0182f19960470687 5000000, fine_ff80818182ee3a4d0182f19960470687 10000000, fine_ff80818182ee3a4d0182f19960470687 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文
第十六条　自然人、法人或者其他组织认为所生产经营的产品符合使用证明商标条件的，在履行该证明商标使用管理规则规定的手续后，可以使用该证明商标，地理标志管理人不得拒绝办理手续。
地理标志管理人无正当理由不予他人使用地理标志的，相关的自然人、法人或者其他组织可以向地理标志管理人所在地知识产权管理部门申诉。知识产权管理部门应当在收到申诉之日起七个工作日内作出书面答复。
期限余量 · 「七个工作日内」
-/
def left_ff808181905e6b3e019072b53e9b2ff3 := remaining .workday 7
theorem rule_ff808181905e6b3e019072b53e9b2ff3 (used : Nat) :
    (∃ r : Int, left_ff808181905e6b3e019072b53e9b2ff3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181905e6b3e019072b53e9b2ff3 .workday 6, left_ff808181905e6b3e019072b53e9b2ff3 .workday 7, left_ff808181905e6b3e019072b53e9b2ff3 .workday 8, left_ff808181905e6b3e019072b53e9b2ff3 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文
第三十五条　违反本条例第二十三条第一项规定，涂污、损坏、擅自移动或者拆除大运河文化遗产保护标识标志和界桩的，由县级以上文化主管部门责令改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
违反本条例第二十三条第二项规定，损毁、破坏大运河市政设施的，由县级以上市政主管部门责令改正、赔偿损失、采取补救措施，可以处警告，情节轻微或者造成五千元以下损失的，对单位处一千元以上一万元以下的罚款，对个人处二百元以上一千元以下的罚款；情节严重或者造成五千元以上损失的，对单位处一万元以上五万元以下的罚款，对个人处二千元以上一万元以下的罚款。
违反本条例第二十三条第三项规定，擅自占用、围圈、挖掘大运河河道的，由县级以上水行政主管部门责令停止违法行为，限期恢复原状，处五万元以上五十万元以下的罚款。
违反本条例第二十三条第二项、第三项规定，损毁、破坏大运河水工设施、航运设施，或者填堵、覆盖大运河河道的，由有关部门依照有关法律、法规规定给予处罚。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a08439b0782fa8 := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a08439b0782fa8 (fen : Nat) :
    fine_ff8081819ff541ea01a08439b0782fa8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08439b0782fa8 199999, fine_ff8081819ff541ea01a08439b0782fa8 200000, fine_ff8081819ff541ea01a08439b0782fa8 1000000, fine_ff8081819ff541ea01a08439b0782fa8 1000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第二十二条　禁止任何单位和个人在城市绿地内停放机动车辆。
违反前款规定，由城市管理行政执法部门、住房和城乡建设部门按照各自职责责令改正；拒不改正的，处五十元以上二百元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff541ea01a0843a14bb2faa := inBand 5000 20000
theorem rule_ff8081819ff541ea01a0843a14bb2faa (fen : Nat) :
    fine_ff8081819ff541ea01a0843a14bb2faa fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a0843a14bb2faa 4999, fine_ff8081819ff541ea01a0843a14bb2faa 5000, fine_ff8081819ff541ea01a0843a14bb2faa 20000, fine_ff8081819ff541ea01a0843a14bb2faa 20001) =
    (false, true, true, false) := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第三十条　违反本条例第十六条第四项规定，固定填埋场所填埋建筑垃圾以外的其他固体废物的，由城市管理部门给予警告，责令改正，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a0843a8dd60803 := inBand 500000 1000000
theorem rule_ff8081819ff54a6401a0843a8dd60803 (fen : Nat) :
    fine_ff8081819ff54a6401a0843a8dd60803 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0843a8dd60803 499999, fine_ff8081819ff54a6401a0843a8dd60803 500000, fine_ff8081819ff54a6401a0843a8dd60803 1000000, fine_ff8081819ff54a6401a0843a8dd60803 1000001) =
    (false, true, true, false) := by decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文
第四十六条　违反本条例规定，在公共场所随意散发小广告的，由城市管理行政执法部门责令改正，可以处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a08438d2d3230a := inBand 10000 50000
theorem rule_ff8081819ff54ab801a08438d2d3230a (fen : Nat) :
    fine_ff8081819ff54ab801a08438d2d3230a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a08438d2d3230a 9999, fine_ff8081819ff54ab801a08438d2d3230a 10000, fine_ff8081819ff54ab801a08438d2d3230a 50000, fine_ff8081819ff54ab801a08438d2d3230a 50001) =
    (false, true, true, false) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第四十四条　违反本条例第十八条规定，损毁保护标志的，由公安机关或者文物行政部门给予警告，情节严重的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161282caa006fcc := inBand 500000 2000000
theorem rule_4028abcc612777930161282caa006fcc (fen : Nat) :
    fine_4028abcc612777930161282caa006fcc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161282caa006fcc 499999, fine_4028abcc612777930161282caa006fcc 500000, fine_4028abcc612777930161282caa006fcc 2000000, fine_4028abcc612777930161282caa006fcc 2000001) =
    (false, true, true, false) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第二十一条　违反本条例规定，擅自占用永久性绿地或者毁坏永久性绿地的，由市、县（区）主管城市绿化的部门责令限期退还、恢复原状，可以处所占绿化用地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当赔偿损失。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a084394fc4230d := inBand 50000 100000
theorem rule_ff8081819ff54ab801a084394fc4230d (fen : Nat) :
    fine_ff8081819ff54ab801a084394fc4230d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a084394fc4230d 49999, fine_ff8081819ff54ab801a084394fc4230d 50000, fine_ff8081819ff54ab801a084394fc4230d 100000, fine_ff8081819ff54ab801a084394fc4230d 100001) =
    (false, true, true, false) := by decide

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文
第三十四条　违反本条例第十二条第二款规定，擅自移动湿地保护标志的，由自然资源等主管部门按照职责分工责令限期改正，处五百元以上二千元以下罚款；破坏湿地保护标志的，由自然资源等主管部门按照职责分工责令限期改正，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff80818198a7eafa0198f3a898e86a3b := inBand 200000 500000
theorem rule_ff80818198a7eafa0198f3a898e86a3b (fen : Nat) :
    fine_ff80818198a7eafa0198f3a898e86a3b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff80818198a7eafa0198f3a898e86a3b 199999, fine_ff80818198a7eafa0198f3a898e86a3b 200000, fine_ff80818198a7eafa0198f3a898e86a3b 500000, fine_ff80818198a7eafa0198f3a898e86a3b 500001) =
    (false, true, true, false) := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第二十三条　违反本条例第十四条第二项规定，将餐厨垃圾和其他垃圾混合收集、运输的，由城市管理部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818793d8520187bb35fd7e431b := inBand 500000 5000000
theorem rule_ff8081818793d8520187bb35fd7e431b (fen : Nat) :
    fine_ff8081818793d8520187bb35fd7e431b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818793d8520187bb35fd7e431b 499999, fine_ff8081818793d8520187bb35fd7e431b 500000, fine_ff8081818793d8520187bb35fd7e431b 5000000, fine_ff8081818793d8520187bb35fd7e431b 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
