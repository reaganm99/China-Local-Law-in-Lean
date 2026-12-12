import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文
第十八条　专业技术人员当其继续教育的权利受到侵犯时，有权向其行政主管部门或者人事行政部门提出申诉；受理申诉的部门应当在接到申诉之日起三十日内作出处理决定。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127d5cf4c14ce := remaining .day 30
theorem rule_4028abcc61277793016127d5cf4c14ce (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d5cf4c14ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d5cf4c14ce .day 29, left_4028abcc61277793016127d5cf4c14ce .day 30, left_4028abcc61277793016127d5cf4c14ce .day 31, left_4028abcc61277793016127d5cf4c14ce .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文
第二十六条　市管理专利工作的部门，自收到专利纠纷调解请求书和有关证据之日起五个工作日内，依法审查，作出是否受理的决定，并书面通知请求人。提交材料不全的，可以要求请求人在规定的期限内补齐材料。
期限余量 · 「自收到专利纠纷调解请求书和有关证据之日起五个工作日内」
-/
def left_4028abcc612777930161282f8bf87304 := remaining .workday 5
theorem rule_4028abcc612777930161282f8bf87304 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f8bf87304 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161282f8bf87304 .workday 4, left_4028abcc612777930161282f8bf87304 .workday 5, left_4028abcc612777930161282f8bf87304 .workday 6, left_4028abcc612777930161282f8bf87304 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文
第二十七条　违反本条例第十五条第二至九项规定的，由市宗教事务部门或者其授权的五当召管理机构责令改正，并处100元以上500元以下的罚款。法律、法规另有规定的从其规定。
罚款区间 · 「100元以上500元以下的罚款」
-/
def fine_ff808181907350630190917c8696762b := inBand 10000 50000
theorem rule_ff808181907350630190917c8696762b (fen : Nat) :
    fine_ff808181907350630190917c8696762b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181907350630190917c8696762b 9999, fine_ff808181907350630190917c8696762b 10000, fine_ff808181907350630190917c8696762b 50000, fine_ff808181907350630190917c8696762b 50001) =
    (false, true, true, false) := by decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文
第二十三条　违反本条例第十一条第四项、第六项，第十六条第四项至第六项规定的，由劳动和社会保障、人事行政主管部门责令限期改正，有违法所得的，没收违法所得；并处以五百元以上二千元以下罚款，情节严重的，吊销其许可证及营业执照。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc6127779301612858e8361848 := inBand 50000 200000
theorem rule_4028abcc6127779301612858e8361848 (fen : Nat) :
    fine_4028abcc6127779301612858e8361848 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc6127779301612858e8361848 49999, fine_4028abcc6127779301612858e8361848 50000, fine_4028abcc6127779301612858e8361848 200000, fine_4028abcc6127779301612858e8361848 200001) =
    (false, true, true, false) := by decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文
第六十四条　违反本条例第三十六条规定，供水单位擅自转让供水设施的，由供水主管部门责令改正，处10万元以上20万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def fine_ff8081819ff54a6401a056db4adc76bf := inBand 10000000 20000000
theorem rule_ff8081819ff54a6401a056db4adc76bf (fen : Nat) :
    fine_ff8081819ff54a6401a056db4adc76bf fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a056db4adc76bf 9999999, fine_ff8081819ff54a6401a056db4adc76bf 10000000, fine_ff8081819ff54a6401a056db4adc76bf 20000000, fine_ff8081819ff54a6401a056db4adc76bf 20000001) =
    (false, true, true, false) := by decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文
第三十五条　违反本条例第十八条规定，供热单位未在试压七十二小时前通知热用户的，由供热行政主管部门责令限期改正，处以5000元以上2万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_ff8081819bdff260019bf97f06a111c7 := inBand 500000 2000000
theorem rule_ff8081819bdff260019bf97f06a111c7 (fen : Nat) :
    fine_ff8081819bdff260019bf97f06a111c7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819bdff260019bf97f06a111c7 499999, fine_ff8081819bdff260019bf97f06a111c7 500000, fine_ff8081819bdff260019bf97f06a111c7 2000000, fine_ff8081819bdff260019bf97f06a111c7 2000001) =
    (false, true, true, false) := by decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文
第十三条　养犬登记证、犬牌丢失或者犬只电子身份标识损毁的，养犬人应当自发现丢失、损毁之日起十个工作日内申请补发、补植。
期限余量 · 「自发现丢失、损毁之日起十个工作日内」
-/
def left_ff808181813cac0801814c69e972578f := remaining .workday 10
theorem rule_ff808181813cac0801814c69e972578f (used : Nat) :
    (∃ r : Int, left_ff808181813cac0801814c69e972578f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181813cac0801814c69e972578f .workday 9, left_ff808181813cac0801814c69e972578f .workday 10, left_ff808181813cac0801814c69e972578f .workday 11, left_ff808181813cac0801814c69e972578f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文
第二十六条　违反本条例第十二条规定，再生水供水水质不符合国家有关标准的，由城市管理综合执法部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款；对用水单位造成损失的，依法承担赔偿责任。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081818c24e05b018caf345c332a9c := inBand 2000000 10000000
theorem rule_ff8081818c24e05b018caf345c332a9c (fen : Nat) :
    fine_ff8081818c24e05b018caf345c332a9c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818c24e05b018caf345c332a9c 1999999, fine_ff8081818c24e05b018caf345c332a9c 2000000, fine_ff8081818c24e05b018caf345c332a9c 10000000, fine_ff8081818c24e05b018caf345c332a9c 10000001) =
    (false, true, true, false) := by decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文
第十三条　用人单位应当自与劳动者建立劳动关系或者形成事实劳动关系之日起计发劳动者工资。
用人单位与劳动者依法终止或者解除劳动合同的，工资计发到劳动合同终止或者解除之日，并自终止或者解除劳动合同之日起三日内一次性付清劳动者工资。
期限余量 · 「自终止或者解除劳动合同之日起三日内」
-/
def left_4028abcc61277793016127f46947347f := remaining .day 3
theorem rule_4028abcc61277793016127f46947347f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f46947347f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127f46947347f .day 2, left_4028abcc61277793016127f46947347f .day 3, left_4028abcc61277793016127f46947347f .day 4, left_4028abcc61277793016127f46947347f .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文
第二十七条　违反本条例第二十条规定的，由商业网点行政主管部门责令限期改正，并可处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127d7a90f16a1 := inBand 1000000 10000000
theorem rule_4028abcc61277793016127d7a90f16a1 (fen : Nat) :
    fine_4028abcc61277793016127d7a90f16a1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d7a90f16a1 999999, fine_4028abcc61277793016127d7a90f16a1 1000000, fine_4028abcc61277793016127d7a90f16a1 10000000, fine_4028abcc61277793016127d7a90f16a1 10000001) =
    (false, true, true, false) := by decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文
第二十四条　负责设置地名标志的部门或者单位应当在标准地名批准后六十日内设置。
新建、改建、扩建的住宅区、道路、桥梁、广场等地名标志应当在工程竣工的同时由有关部门或者单位负责设置完成；工程分期施工的，应当在每期工程竣工的同时设置完成相应的地名标志。
期限余量 · 「六十日内」
-/
def left_ff8081819ff54a6401a056dd5d3c76ff := remaining .day 60
theorem rule_ff8081819ff54a6401a056dd5d3c76ff (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a056dd5d3c76ff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff54a6401a056dd5d3c76ff .day 59, left_ff8081819ff54a6401a056dd5d3c76ff .day 60, left_ff8081819ff54a6401a056dd5d3c76ff .day 61, left_ff8081819ff54a6401a056dd5d3c76ff .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文
第五十七条　建设单位应当按照建设工程规划许可证或者乡村建设规划许可证要求组织放线。
建设单位在放线时，应当向城乡规划主管部门提出申请。城乡规划主管部门应当自接到申请之日起三日内现场核验放线情况。
期限余量 · 「自接到申请之日起三日内」
-/
def left_ff80818190734f1d0190917dc863061f := remaining .day 3
theorem rule_ff80818190734f1d0190917dc863061f (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190917dc863061f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818190734f1d0190917dc863061f .day 2, left_ff80818190734f1d0190917dc863061f .day 3, left_ff80818190734f1d0190917dc863061f .day 4, left_ff80818190734f1d0190917dc863061f .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文
第四十九条　未依照本条例第二十一条规定取得城市公共汽车线路运营权擅自从事运营的，由城市公共交通主管部门责令停止运营，没收违法所得，并处2万元以上3万元以下罚款。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def fine_ff8081818f19d3bc018f606ffa704ffb := inBand 2000000 3000000
theorem rule_ff8081818f19d3bc018f606ffa704ffb (fen : Nat) :
    fine_ff8081818f19d3bc018f606ffa704ffb fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (fine_ff8081818f19d3bc018f606ffa704ffb 1999999, fine_ff8081818f19d3bc018f606ffa704ffb 2000000, fine_ff8081818f19d3bc018f606ffa704ffb 3000000, fine_ff8081818f19d3bc018f606ffa704ffb 3000001) =
    (false, true, true, false) := by decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文
第八条　房地产开发企业登记事项发生变更时，应当在三十日内，向市工商行政管理部门申请办理变更手续，并到市房产行政主管部门备案。
期限余量 · 「三十日内」
-/
def left_ff808081736ba74201740efe257d5513 := remaining .day 30
theorem rule_ff808081736ba74201740efe257d5513 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201740efe257d5513 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba74201740efe257d5513 .day 29, left_ff808081736ba74201740efe257d5513 .day 30, left_ff808081736ba74201740efe257d5513 .day 31, left_ff808081736ba74201740efe257d5513 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文
第三十七条　违反本条例第十六条规定，未在公园绿地、居住用地附属绿地和单位附属绿地醒目的地方设置绿地平面图的，由区人民政府城市管理部门责令限期改正，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081819aedd759019b48e6d31d1100 := inBand 100000 500000
theorem rule_ff8081819aedd759019b48e6d31d1100 (fen : Nat) :
    fine_ff8081819aedd759019b48e6d31d1100 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819aedd759019b48e6d31d1100 99999, fine_ff8081819aedd759019b48e6d31d1100 100000, fine_ff8081819aedd759019b48e6d31d1100 500000, fine_ff8081819aedd759019b48e6d31d1100 500001) =
    (false, true, true, false) := by decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文
第四十九条　市和旗县区妇女联合会等妇女组织对侵害妇女权益的行为，有权要求并协助有关部门或者单位查处。有关部门或者单位应当在十五个工作日内依法查处并作出答复；逾期不作出处理也不答复或者处理不当的，市和旗县区人民政府妇女（儿童）工作委员会、妇女联合会可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。
期限余量 · 「十五个工作日内」
-/
def left_ff80818190734f1d0190917f1f880626 := remaining .workday 15
theorem rule_ff80818190734f1d0190917f1f880626 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190917f1f880626 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818190734f1d0190917f1f880626 .workday 14, left_ff80818190734f1d0190917f1f880626 .workday 15, left_ff80818190734f1d0190917f1f880626 .workday 16, left_ff80818190734f1d0190917f1f880626 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文
第五十条　城镇排水主管部门对符合条件的排水户，自受理申请之日起十五日内核发排水许可证。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_ff8081819cf9f6cf019dad9a3964171f := remaining .day 15
theorem rule_ff8081819cf9f6cf019dad9a3964171f (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019dad9a3964171f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819cf9f6cf019dad9a3964171f .day 14, left_ff8081819cf9f6cf019dad9a3964171f .day 15, left_ff8081819cf9f6cf019dad9a3964171f .day 16, left_ff8081819cf9f6cf019dad9a3964171f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文
第二十九条　违反本条例第十八条第二款规定，建筑垃圾消纳场接收生活垃圾、工业固体废物、农业固体废物的，由旗县区人民政府市容环境卫生主管部门责令限期改正，给予警告，处5000元以上1万元以下罚款。
罚款区间 · 「5000元以上1万元以下罚款」
-/
def fine_ff8081819ff54ab801a056dae1fc34ea := inBand 500000 1000000
theorem rule_ff8081819ff54ab801a056dae1fc34ea (fen : Nat) :
    fine_ff8081819ff54ab801a056dae1fc34ea fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a056dae1fc34ea 499999, fine_ff8081819ff54ab801a056dae1fc34ea 500000, fine_ff8081819ff54ab801a056dae1fc34ea 1000000, fine_ff8081819ff54ab801a056dae1fc34ea 1000001) =
    (false, true, true, false) := by decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文
第五十六条　对严重侵害未成年人合法权益的行为，有关部门、单位不予处理或者处理不当的，由民政部门向有关部门、单位发出督促处理建议书，有关部门、单位应当自接到督促处理建议书之日起三十日内依法处理并作出答复；逾期不处理也不答复的，由其上级机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分。
期限余量 · 「自接到督促处理建议书之日起三十日内」
-/
def left_ff80818190734f1d0190917a9c7f0617 := remaining .day 30
theorem rule_ff80818190734f1d0190917a9c7f0617 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190917a9c7f0617 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818190734f1d0190917a9c7f0617 .day 29, left_ff80818190734f1d0190917a9c7f0617 .day 30, left_ff80818190734f1d0190917a9c7f0617 .day 31, left_ff80818190734f1d0190917a9c7f0617 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文
第十七条　市和旗县区人民政府水行政主管部门，自接到《水土保持方案报告书》之日起十个工作日内作出是否批准的决定；自接到《水土保持方案报告表》之日起七个工作日内作出是否批准的决定。对于性质特殊或者大型开发建设项目的《水土保持方案报告书》，在十个工作日内不能作出审查决定的，经审批部门负责人批准，可以延长十个工作日，并将延长期限的理由书面告知申请单位或者个人。
期限余量 · 「自接到《水土保持方案报告书》之日起十个工作日内」
-/
def left_ff8081819ff54a6401a056dbb0f976c9 := remaining .workday 10
theorem rule_ff8081819ff54a6401a056dbb0f976c9 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a056dbb0f976c9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ff54a6401a056dbb0f976c9 .workday 9, left_ff8081819ff54a6401a056dbb0f976c9 .workday 10, left_ff8081819ff54a6401a056dbb0f976c9 .workday 11, left_ff8081819ff54a6401a056dbb0f976c9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文
第三十条　违反本条例第十九条第一款规定，重点用水户未按照要求完成用水审计整改的，由有管理权限的水行政主管部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a056dc1f7676d6 := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a056dc1f7676d6 (fen : Nat) :
    fine_ff8081819ff54a6401a056dc1f7676d6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a056dc1f7676d6 999999, fine_ff8081819ff54a6401a056dc1f7676d6 1000000, fine_ff8081819ff54a6401a056dc1f7676d6 3000000, fine_ff8081819ff54a6401a056dc1f7676d6 3000001) =
    (false, true, true, false) := by decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文
第三十四条　违反本条例第十七条规定，擅自移动、毁损界桩，由河道主管部门责令改正，恢复原状，处200元以上2000元以下的罚款。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def fine_ff8081819150458d019192c9ada11888 := inBand 20000 200000
theorem rule_ff8081819150458d019192c9ada11888 (fen : Nat) :
    fine_ff8081819150458d019192c9ada11888 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819150458d019192c9ada11888 19999, fine_ff8081819150458d019192c9ada11888 20000, fine_ff8081819150458d019192c9ada11888 200000, fine_ff8081819150458d019192c9ada11888 200001) =
    (false, true, true, false) := by decide

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文
第二十六条　技术监控设备采集的车辆称重数据、照片等记录资料应当真实、清晰、完整、准确。
市和旗县区人民政府交通运输主管部门和公安机关应当对记录资料进行审核。审核认定真实有效的，可以作为认定违法超限超载运输行为的证据。
经审核认定违法超限超载运输的，应当及时将违法事实、行政处罚信息按照机动车备案信息中的联系方式以书面通知、电话、手机短信、移动互联网应用程序等方式告知货物运输车辆所有人或者货物运输车辆驾驶人。无法通过上述方式告知的，可以通过公告的方式告知。货物运输车辆所有人或者货物运输车辆驾驶人应当自接到告知或者公告通知之日起三十日内进行处理。
期限余量 · 「自接到告知或者公告通知之日起三十日内」
-/
def left_ff808181927f12760193fd73aa080350 := remaining .day 30
theorem rule_ff808181927f12760193fd73aa080350 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193fd73aa080350 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760193fd73aa080350 .day 29, left_ff808181927f12760193fd73aa080350 .day 30, left_ff808181927f12760193fd73aa080350 .day 31, left_ff808181927f12760193fd73aa080350 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文
第二十八条　违反本条例第十四条规定，破坏、移动湿地保护界标的，由林业主管部门责令限期恢复原状，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_4028abcc61277793016128737c3b3170 := inBand 50000 200000
theorem rule_4028abcc61277793016128737c3b3170 (fen : Nat) :
    fine_4028abcc61277793016128737c3b3170 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016128737c3b3170 49999, fine_4028abcc61277793016128737c3b3170 50000, fine_4028abcc61277793016128737c3b3170 200000, fine_4028abcc61277793016128737c3b3170 200001) =
    (false, true, true, false) := by decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文
第十五条　除管道燃气经营企业外，市或者旗县区人民政府燃气主管部门按照职责管理权限对申请从事燃气经营的企业自受理申请之日起二十日内审查完毕，作出许可决定的，颁发燃气经营许可证；不予许可的，书面通知申请人并说明理由。
未取得燃气经营许可证的企业，不得从事燃气经营活动。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819aedd494019b48fe55ee0dd6 := remaining .day 20
theorem rule_ff8081819aedd494019b48fe55ee0dd6 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b48fe55ee0dd6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819aedd494019b48fe55ee0dd6 .day 19, left_ff8081819aedd494019b48fe55ee0dd6 .day 20, left_ff8081819aedd494019b48fe55ee0dd6 .day 21, left_ff8081819aedd494019b48fe55ee0dd6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文
第二十五条　病媒生物预防控制服务机构应当自取得营业执照之日起十五日内，向市爱国卫生工作机构备案。市爱国卫生工作机构应当向社会公布备案的病媒生物预防控制服务机构名录。
从事病媒生物预防控制服务人员，应当经培训合格后方可上岗。
病媒生物预防控制使用的药物、器械应当符合国家的相关规定，禁止使用违禁药品。
期限余量 · 「自取得营业执照之日起十五日内」
-/
def left_4028abcc612777930161282281a96475 := remaining .day 15
theorem rule_4028abcc612777930161282281a96475 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282281a96475 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282281a96475 .day 14, left_4028abcc612777930161282281a96475 .day 15, left_4028abcc612777930161282281a96475 .day 16, left_4028abcc612777930161282281a96475 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文
第三十二条　市和旗县区人民政府物业行政主管部门应当建立受理物业管理投诉制度，在物业管理区域内显著位置公布投诉举报受理方式，及时处理业主、业主委员会、物业使用人和物业服务人在物业管理活动中的投诉举报。对实名投诉举报的，应当自受理投诉举报之日起十个工作日内答复投诉举报人，并为实名投诉举报人保密。
苏木乡镇人民政府、街道办事处以及嘎查村民委员会、居民委员会应当对物业管理活动中的投诉进行调解。
期限余量 · 「自受理投诉举报之日起十个工作日内」
-/
def left_ff808181842c261c018543dae81d4fad := remaining .workday 10
theorem rule_ff808181842c261c018543dae81d4fad (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018543dae81d4fad .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181842c261c018543dae81d4fad .workday 9, left_ff808181842c261c018543dae81d4fad .workday 10, left_ff808181842c261c018543dae81d4fad .workday 11, left_ff808181842c261c018543dae81d4fad .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文
第四十四条　违反本条例第二十三条规定，擅自割草的，由城中草原行政主管部门责令改正，处1000元以上2000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def fine_ff8081819b697220019b6d5333c5165c := inBand 100000 200000
theorem rule_ff8081819b697220019b6d5333c5165c (fen : Nat) :
    fine_ff8081819b697220019b6d5333c5165c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819b697220019b6d5333c5165c 99999, fine_ff8081819b697220019b6d5333c5165c 100000, fine_ff8081819b697220019b6d5333c5165c 200000, fine_ff8081819b697220019b6d5333c5165c 200001) =
    (false, true, true, false) := by decide

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文
第二十七条　市、旗县区人民政府生态环境、水行政、卫生健康、城市管理等有关部门，应当建立和实行破坏饮用水水源违法行为的投诉、举报制度。对不属于本部门职责范围的投诉、举报，应当在收到投诉、举报之日起二日内移交有管辖权的部门。
期限余量 · 「二日内」
-/
def left_ff8081819ff54ab801a056da80ac34e4 := remaining .day 2
theorem rule_ff8081819ff54ab801a056da80ac34e4 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a056da80ac34e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff8081819ff54ab801a056da80ac34e4 .day 1, left_ff8081819ff54ab801a056da80ac34e4 .day 2, left_ff8081819ff54ab801a056da80ac34e4 .day 3, left_ff8081819ff54ab801a056da80ac34e4 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
