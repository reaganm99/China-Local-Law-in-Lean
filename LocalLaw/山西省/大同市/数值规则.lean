import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文
第三十九条　违反本条例规定，刻划、涂污或者损毁文物的，由云冈石窟保护管理机构给予警告，尚不严重的，并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff808081736ba74201744e1b73d70b2d := inBand 10000 20000
theorem rule_ff808081736ba74201744e1b73d70b2d (fen : Nat) :
    fine_ff808081736ba74201744e1b73d70b2d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff808081736ba74201744e1b73d70b2d 9999, fine_ff808081736ba74201744e1b73d70b2d 10000, fine_ff808081736ba74201744e1b73d70b2d 20000, fine_ff808081736ba74201744e1b73d70b2d 20001) =
    (false, true, true, false) := by decide

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文
第二十六条　违反本条例规定，在重点保护区擅自离开人行步道进入保护区，攀爬土林的，由市人民政府依法委托的管理机构责令改正；拒不改正的，处以一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8080817703add201773c9d776e468e := inBand 10000 100000
theorem rule_ff8080817703add201773c9d776e468e (fen : Nat) :
    fine_ff8080817703add201773c9d776e468e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8080817703add201773c9d776e468e 9999, fine_ff8080817703add201773c9d776e468e 10000, fine_ff8080817703add201773c9d776e468e 100000, fine_ff8080817703add201773c9d776e468e 100001) =
    (false, true, true, false) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文
第四十条　市人民政府发布的规章、决定、命令，县、区人民代表大会及其常务委员会作出的决议、决定，应当在公布之日起三十日内报送市人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612870e2082efa := remaining .day 30
theorem rule_4028abcc6127779301612870e2082efa (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612870e2082efa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612870e2082efa .day 29, left_4028abcc6127779301612870e2082efa .day 30, left_4028abcc6127779301612870e2082efa .day 31, left_4028abcc6127779301612870e2082efa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文
第十五条　依据本规定向市人大常委会提出的重大事项议案，常委会会议经审议而未作出决议、决定的，应当由常委会办公室在市人大常委会会议闭会后七日内，以书面形式将审议意见反馈给提出机关。
期限余量 · 「七日内」
-/
def left_4028abcc612777930161287a62003711 := remaining .day 7
theorem rule_4028abcc612777930161287a62003711 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287a62003711 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161287a62003711 .day 6, left_4028abcc612777930161287a62003711 .day 7, left_4028abcc612777930161287a62003711 .day 8, left_4028abcc612777930161287a62003711 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文
第三十八条　常务委员会会议通过的决议、决定、任免名单，应当及时在《大同市人民代表大会常务委员会公报》上公布，并于会议结束后三日内在《大同日报》等主要新闻媒体上予以公布。
期限余量 · 「三日内」
-/
def left_ff808181927f0e7b0194073cbbb22917 := remaining .day 3
theorem rule_ff808181927f0e7b0194073cbbb22917 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0194073cbbb22917 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f0e7b0194073cbbb22917 .day 2, left_ff808181927f0e7b0194073cbbb22917 .day 3, left_ff808181927f0e7b0194073cbbb22917 .day 4, left_ff808181927f0e7b0194073cbbb22917 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文
第三十七条　承办单位应当建立和健全办理代表建议、批评和意见的制度，实行主管领导和具体承办人员分级负责制，严格办理程序，提高办理质量。
承办单位收到代表建议、批评和意见后，应当认真清点、登记，及时研究。对不属于本单位职责范围内的代表建议、批评和意见，应当在收到之日起七日内，向交办机构说明情况，由交办机构重新确定承办单位并交办。不得自行转办。
期限余量 · 「七日内」
-/
def left_4028abcc612777930161287071682e8b := remaining .day 7
theorem rule_4028abcc612777930161287071682e8b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287071682e8b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161287071682e8b .day 6, left_4028abcc612777930161287071682e8b .day 7, left_4028abcc612777930161287071682e8b .day 8, left_4028abcc612777930161287071682e8b .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文
第十六条　人民防空工程建设单位应当从竣工验收合格之日起十五日内，将建设工程竣工验收报告和规划和自然资源、应急管理等部门出具的认可文件，报出具人民防空工程建设审查批准书的人民防空主管部门备案，同时将人民防空主管部门出具的认可文件报住房城乡建设主管部门备案。
人民防空工程建设单位应在竣工验收后三十日内，向出具人民防空工程建设审查批准书的人民防空主管部门移交相关建设项目档案。
期限余量 · 「三十日内」
-/
def left_ff808081736ba74201744dda79bb0a00 := remaining .day 30
theorem rule_ff808081736ba74201744dda79bb0a00 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201744dda79bb0a00 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba74201744dda79bb0a00 .day 29, left_ff808081736ba74201744dda79bb0a00 .day 30, left_ff808081736ba74201744dda79bb0a00 .day 31, left_ff808081736ba74201744dda79bb0a00 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文
第十六条　企业应当自集体合同生效之日起十日内，向全体职工公布生效的集体合同正式文本。同时将生效后的集体合同正式文本及说明及时报送企业所在地的市、县（区）工会备案，同时企业工会报上一级工会。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_ff808081736bb19d0174344ce1a97df9 := remaining .day 10
theorem rule_ff808081736bb19d0174344ce1a97df9 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174344ce1a97df9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736bb19d0174344ce1a97df9 .day 9, left_ff808081736bb19d0174344ce1a97df9 .day 10, left_ff808081736bb19d0174344ce1a97df9 .day 11, left_ff808081736bb19d0174344ce1a97df9 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文
第十条　企业工会应当采取多种方式组织职工对企业公开的事项进行监督，对企业公开的事项提出意见和建议，并将职工提出的意见和建议反馈给企业企务公开责任人。
企业企务公开责任人对企业工会反馈的意见和建议应当在三十日内给予答复或者说明，对其中需要整改的事项应当采取措施及时整改，并接受职工监督。
期限余量 · 「三十日内」
-/
def left_ff808081736ba7420174346d47237b55 := remaining .day 30
theorem rule_ff808081736ba7420174346d47237b55 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420174346d47237b55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba7420174346d47237b55 .day 29, left_ff808081736ba7420174346d47237b55 .day 30, left_ff808081736ba7420174346d47237b55 .day 31, left_ff808081736ba7420174346d47237b55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文
第十四条　博物馆应当自登记之日起建立电子和纸质的藏品总账、分类账及藏品档案，并报市、县（区）人民政府文物主管部门备案。
新取得的藏品入库之日起三十日内应当建立电子和纸质的藏品档案，登入藏品总账和分类账，并报市、县（区）人民政府文物主管部门备案。
期限余量 · 「三十日内」
-/
def left_ff8081818f19d70e018f5b563d63379e := remaining .day 30
theorem rule_ff8081818f19d70e018f5b563d63379e (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f5b563d63379e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d70e018f5b563d63379e .day 29, left_ff8081818f19d70e018f5b563d63379e .day 30, left_ff8081818f19d70e018f5b563d63379e .day 31, left_ff8081818f19d70e018f5b563d63379e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文
第三十二条　违反本条例规定，有下列情形之一的，由商务主管部门会同有关行政主管部门予以处罚：
（一）在禁止设立再生资源回收站点的地点设立再生资源回收站点的，责令其限期拆除；逾期不拆除的，处以一千元以上三千元以下罚款；
（二）单位和个人在回收站（点）对再生资源进行拆解、清洗等加工业务，影响环境的，责令改正；逾期未改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808081736ba74201744cafc002083a := inBand 100000 300000
theorem rule_ff808081736ba74201744cafc002083a (fen : Nat) :
    fine_ff808081736ba74201744cafc002083a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808081736ba74201744cafc002083a 99999, fine_ff808081736ba74201744cafc002083a 100000, fine_ff808081736ba74201744cafc002083a 300000, fine_ff808081736ba74201744cafc002083a 300001) =
    (false, true, true, false) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文
第三十七条　市人民代表大会或市人民代表大会常务委员会审议通过的地方性法规，应当在十日内报请省人民代表大会常务委员会批准。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161287a54f53709 := remaining .day 10
theorem rule_4028abcc612777930161287a54f53709 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287a54f53709 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161287a54f53709 .day 9, left_4028abcc612777930161287a54f53709 .day 10, left_4028abcc612777930161287a54f53709 .day 11, left_4028abcc612777930161287a54f53709 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文
第八十六条　未经放线、验线，擅自进行建设的，由市、县城乡规划主管部门责令停止建设，限期改正，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016128754502332c := inBand 5000000 10000000
theorem rule_4028abcc61277793016128754502332c (fen : Nat) :
    fine_4028abcc61277793016128754502332c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128754502332c 4999999, fine_4028abcc61277793016128754502332c 5000000, fine_4028abcc61277793016128754502332c 10000000, fine_4028abcc61277793016128754502332c 10000001) =
    (false, true, true, false) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文
第二十五条　计量水表应当准确，误差应当符合国家规定的标准。
用户对计量水表准确度有异议的，可向城市供水企业提出校表申请。城市供水企业自接到申请之日起15日内，应当委托法定的水表鉴定部门校验。校验合格的，用户应当承担校验费并按原计量数交纳水费；校验不合格的，校验费和超出国家规定误差标准的水费由城市供水企业承担。
期限余量 · 「自接到申请之日起15日内」
-/
def left_4028abcc6127779301612813346053c2 := remaining .day 15
theorem rule_4028abcc6127779301612813346053c2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612813346053c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612813346053c2 .day 14, left_4028abcc6127779301612813346053c2 .day 15, left_4028abcc6127779301612813346053c2 .day 16, left_4028abcc6127779301612813346053c2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文
第二十八条　热源单位、供热单位未经市供热主管部门批准，不得停业或者歇业；确需停业或者歇业的，应当在供热期开始五个月前向市供热主管部门提出申请，市供热主管部门应当自接到申请之日起十日内作出是否批准的决定。
期限余量 · 「自接到申请之日起十日内」
-/
def left_ff808081736ba74201744cac2b5f0808 := remaining .day 10
theorem rule_ff808081736ba74201744cac2b5f0808 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201744cac2b5f0808 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736ba74201744cac2b5f0808 .day 9, left_ff808081736ba74201744cac2b5f0808 .day 10, left_ff808081736ba74201744cac2b5f0808 .day 11, left_ff808081736ba74201744cac2b5f0808 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文
第十七条　养犬人的姓名或者名称、联系方式、犬只饲养地等信息变更的，养犬人应当自信息变更之日起十五日内向登记机关申请办理变更登记。
期限余量 · 「自信息变更之日起十五日内」
-/
def left_ff80818197ef4c3f0197f83281f321c9 := remaining .day 15
theorem rule_ff80818197ef4c3f0197f83281f321c9 (used : Nat) :
    (∃ r : Int, left_ff80818197ef4c3f0197f83281f321c9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818197ef4c3f0197f83281f321c9 .day 14, left_ff80818197ef4c3f0197f83281f321c9 .day 15, left_ff80818197ef4c3f0197f83281f321c9 .day 16, left_ff80818197ef4c3f0197f83281f321c9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文
第三十九条　违反本办法规定，在公共厕所、垃圾点等周边私搭乱建的，由城市市容和环境卫生主管部门责令改正或者限期清理；拒不改正或者清理的，对单位处五百元以上二千元以下罚款；对个人处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff80808177e75f8801781a1d513c3350 := inBand 10000 20000
theorem rule_ff80808177e75f8801781a1d513c3350 (fen : Nat) :
    fine_ff80808177e75f8801781a1d513c3350 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80808177e75f8801781a1d513c3350 9999, fine_ff80808177e75f8801781a1d513c3350 10000, fine_ff80808177e75f8801781a1d513c3350 20000, fine_ff80808177e75f8801781a1d513c3350 20001) =
    (false, true, true, false) := by decide

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文
第三十七条　违反本条例规定，擅自占用城市绿地的，由城市绿化主管部门责令限期退还、恢复原状，可以并处一万元以上三万元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817f3b2e8d017f673831313778 := inBand 1000000 3000000
theorem rule_ff8081817f3b2e8d017f673831313778 (fen : Nat) :
    fine_ff8081817f3b2e8d017f673831313778 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f673831313778 999999, fine_ff8081817f3b2e8d017f673831313778 1000000, fine_ff8081817f3b2e8d017f673831313778 3000000, fine_ff8081817f3b2e8d017f673831313778 3000001) =
    (false, true, true, false) := by decide

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文
第三十五条　因供水、用水设施、设备损坏未及时抢修造成用水浪费的，市城市节约用水行政主管部门对城市公共供水、自建设施供水或用水单位处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc612777930161287659fe3444 := inBand 500000 3000000
theorem rule_4028abcc612777930161287659fe3444 (fen : Nat) :
    fine_4028abcc612777930161287659fe3444 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc612777930161287659fe3444 499999, fine_4028abcc612777930161287659fe3444 500000, fine_4028abcc612777930161287659fe3444 3000000, fine_4028abcc612777930161287659fe3444 3000001) =
    (false, true, true, false) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文
第三十八条　城市公共停车场经营管理者应当自停车场投入使用之日起十五日内，向所在地市政设施主管部门备案。
期限余量 · 「自停车场投入使用之日起十五日内」
-/
def left_ff808181927f12760196a4eb5d2a1913 := remaining .day 15
theorem rule_ff808181927f12760196a4eb5d2a1913 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196a4eb5d2a1913 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760196a4eb5d2a1913 .day 14, left_ff808181927f12760196a4eb5d2a1913 .day 15, left_ff808181927f12760196a4eb5d2a1913 .day 16, left_ff808181927f12760196a4eb5d2a1913 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文
第十条　建筑工程开工前，建筑施工企业应持相应的建筑安全生产许可证、中标通知书和施工组织设计，按规定向市建筑安全生产监督管理机构或者县(区)住房城乡建设主管部门领取建筑安全生产监督注册备案登记表，经审查合格后，方可开工。
市建筑安全生产监督管理机构或者县(区)住房城乡建设主管部门应当在七个工作日内审查完毕。
期限余量 · 「七个工作日内」
-/
def left_ff808081736bb19d0174340b76847cea := remaining .workday 7
theorem rule_ff808081736bb19d0174340b76847cea (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174340b76847cea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081736bb19d0174340b76847cea .workday 6, left_ff808081736bb19d0174340b76847cea .workday 7, left_ff808081736bb19d0174340b76847cea .workday 8, left_ff808081736bb19d0174340b76847cea .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文
第三十六条　违反本条例规定，建设单位使用伪造的节能建筑能效标识或者冒用建筑能效标识的，由住房城乡建设主管部门责令限期改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808174686e4f017471d31ac20446 := inBand 1000000 5000000
theorem rule_ff80808174686e4f017471d31ac20446 (fen : Nat) :
    fine_ff80808174686e4f017471d31ac20446 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808174686e4f017471d31ac20446 999999, fine_ff80808174686e4f017471d31ac20446 1000000, fine_ff80808174686e4f017471d31ac20446 5000000, fine_ff80808174686e4f017471d31ac20446 5000001) =
    (false, true, true, false) := by decide

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文
第二十九条　违反本条例规定，有下列行为之一的，由市、县（区）人民政府水行政主管部门责令停止违法行为，并按照下列规定追究法律责任：
（一）在引调水工程沿线保护范围从事采石、采砂、取土、爆破等活动的，限期采取补救措施，并处一万元以上五万元以下的罚款，有违法所得的没收违法所得；
（二）擅自在河道保护范围建设拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆的，限期拆除，逾期不拆除的，依法强行拆除，所需费用由违法行为人承担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a144173201a1a9437077281f := inBand 1000000 5000000
theorem rule_ff808181a144173201a1a9437077281f (fen : Nat) :
    fine_ff808181a144173201a1a9437077281f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a144173201a1a9437077281f 999999, fine_ff808181a144173201a1a9437077281f 1000000, fine_ff808181a144173201a1a9437077281f 5000000, fine_ff808181a144173201a1a9437077281f 5000001) =
    (false, true, true, false) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文
第十条　户外广告设施应当自审核批准之日起三十日内设置；广告内容应当在三个月内发布；逾期未设置和发布的，其审批即行失效。
期限余量 · 「自审核批准之日起三十日内」
-/
def left_ff808081736bb19d017433f01a2f7c66 := remaining .day 30
theorem rule_ff808081736bb19d017433f01a2f7c66 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017433f01a2f7c66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d017433f01a2f7c66 .day 29, left_ff808081736bb19d017433f01a2f7c66 .day 30, left_ff808081736bb19d017433f01a2f7c66 .day 31, left_ff808081736bb19d017433f01a2f7c66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文
第二十二条　违反本条例规定，擅自在现场搅拌混凝土的，由散装水泥和预拌混凝土行政主管部门责令改正，可并处一万元以上五万元以下的罚款；逾期不改正的，依法责令停工整顿。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161288da0da4408 := inBand 1000000 5000000
theorem rule_4028abcc612777930161288da0da4408 (fen : Nat) :
    fine_4028abcc612777930161288da0da4408 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161288da0da4408 999999, fine_4028abcc612777930161288da0da4408 1000000, fine_4028abcc612777930161288da0da4408 5000000, fine_4028abcc612777930161288da0da4408 5000001) =
    (false, true, true, false) := by decide

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文
第二十条　违反本条例规定，在文瀛湖景区有下列行为之一的，由文瀛湖保护主管部门按照下列规定予以处罚：
（一）未经审核挖掘、占用道路、绿地，或者举办大型体育活动、拍摄商业性影视作品的，责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处二千元以上二万元以下的罚款；
（二）非法占用、围圈、填堵文瀛湖水体、水面的，责令停止违法行为、限期恢复原状或者采取其他补救措施，并处以二万元以上十万元以下的罚款；
（三）在景物、设施上刻划、涂污或者在景区乱扔垃圾的，责令恢复原状或者采取其他补救措施，处五十元的罚款；
（四）野炊、燃放烟花爆竹、堆放易燃易爆危险物品的，责令改正；拒不改正的，可以处二百元以上五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_2c90e5b9692e8253016947cb37221cb8 := inBand 2000000 10000000
theorem rule_2c90e5b9692e8253016947cb37221cb8 (fen : Nat) :
    fine_2c90e5b9692e8253016947cb37221cb8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5b9692e8253016947cb37221cb8 1999999, fine_2c90e5b9692e8253016947cb37221cb8 2000000, fine_2c90e5b9692e8253016947cb37221cb8 10000000, fine_2c90e5b9692e8253016947cb37221cb8 10000001) =
    (false, true, true, false) := by decide

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文
第四十九条　违反本条例规定，导游人员在导游活动中欺骗、胁迫旅游者消费或者与经营者串通欺骗、胁迫旅游者消费的，由市、县（区）旅游主管部门责令改正，处一千元以上三万元以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销导游证并予以公告；对委派该导游人员的旅行社给予警告直至责令停业整顿;
构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def fine_ff808081777d0c940177d304b21655cc := inBand 100000 3000000
theorem rule_ff808081777d0c940177d304b21655cc (fen : Nat) :
    fine_ff808081777d0c940177d304b21655cc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff808081777d0c940177d304b21655cc 99999, fine_ff808081777d0c940177d304b21655cc 100000, fine_ff808081777d0c940177d304b21655cc 3000000, fine_ff808081777d0c940177d304b21655cc 3000001) =
    (false, true, true, false) := by decide

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文
第十八条　违反本条例规定，储油库、加油（气）站拒绝接受监督检查或者未加装油气回收装置的，由生态环境主管部门处以三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_ff808081736bb19d01744dadbff10c2d := inBand 300000 1000000
theorem rule_ff808081736bb19d01744dadbff10c2d (fen : Nat) :
    fine_ff808081736bb19d01744dadbff10c2d fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808081736bb19d01744dadbff10c2d 299999, fine_ff808081736bb19d01744dadbff10c2d 300000, fine_ff808081736bb19d01744dadbff10c2d 1000000, fine_ff808081736bb19d01744dadbff10c2d 1000001) =
    (false, true, true, false) := by decide

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文
第十八条　村民对村民委员会成员违反本条例的行为不予改正的，有权向乡（镇）人民政府反映。乡（镇）人民政府应当自接到村民反映问题之日起十五日内负责调查处理。
村民对乡（镇）人民政府在规定的时间内就其反映的问题未作处理，或者对村民委员会的改正结果不满意的，可以向市、县（区）人民政府反映；市、县（区）人民政府应当责成乡（镇）人民政府限期办理，必要时可以直接组织调查处理。
期限余量 · 「自接到村民反映问题之日起十五日内」
-/
def left_ff808081736ba74201744799ab360453 := remaining .day 15
theorem rule_ff808081736ba74201744799ab360453 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201744799ab360453 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736ba74201744799ab360453 .day 14, left_ff808081736ba74201744799ab360453 .day 15, left_ff808081736ba74201744799ab360453 .day 16, left_ff808081736ba74201744799ab360453 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文
第十五条　违反本办法，有下列行为之一的，由民政部门会同有关部门，责令限期改正，没收违法所得，吊销《山西省生产销售丧葬用品许可证》，并处违法所得的1倍以上3倍以下罚款，对拒绝提供或不如实提供违法所得的，处以一千元以上，五千元以下罚款：
（一）在实行火葬的区域内生产经营棺木的；
（二）未领取《山西省生产销售丧葬用品许可证》生产销售丧葬用品的；
（三）制作、销售封建迷信丧葬用品的；
（四）未经批准建立经营性公墓的；
（五）利用公益性公墓开展经营性业务的。
罚款区间 · 「一千元以上，五千元以下罚款」
-/
def fine_4028abcc612777930161285ea7321ddd := inBand 100000 500000
theorem rule_4028abcc612777930161285ea7321ddd (fen : Nat) :
    fine_4028abcc612777930161285ea7321ddd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161285ea7321ddd 99999, fine_4028abcc612777930161285ea7321ddd 100000, fine_4028abcc612777930161285ea7321ddd 500000, fine_4028abcc612777930161285ea7321ddd 500001) =
    (false, true, true, false) := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文
第二十六条　违反本条例规定，危害气象探测环境的，由气象主管机构责令其停止违法行为，限期拆除或者恢复原状，情节严重的，对违法单位处二万元以上五万元以下罚款，对违法个人处五百元以上五千元以下罚款；逾期拒不拆除或者不恢复原状的，由气象主管机构依法申请人民法院强制执行；造成损害的，依法承担赔偿责任。
在气象探测环境保护范围内，违法批准占用土地的，或者非法占用土地新建建筑物或者其他设施的，依照城乡规划、土地管理等相关法律法规的规定处罚。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff808081736bb19d01744db9de220c69 := inBand 2000000 5000000
theorem rule_ff808081736bb19d01744db9de220c69 (fen : Nat) :
    fine_ff808081736bb19d01744db9de220c69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808081736bb19d01744db9de220c69 1999999, fine_ff808081736bb19d01744db9de220c69 2000000, fine_ff808081736bb19d01744db9de220c69 5000000, fine_ff808081736bb19d01744db9de220c69 5000001) =
    (false, true, true, false) := by decide

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文
第二十三条　违反本条例，生产建设单位未开展水土保持监测工作的，由市、县（区）人民政府水行政主管部门责令限期整改；逾期不改的，处以三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_ff808081713927d10171634a53d33499 := inBand 3000000 5000000
theorem rule_ff808081713927d10171634a53d33499 (fen : Nat) :
    fine_ff808081713927d10171634a53d33499 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808081713927d10171634a53d33499 2999999, fine_ff808081713927d10171634a53d33499 3000000, fine_ff808081713927d10171634a53d33499 5000000, fine_ff808081713927d10171634a53d33499 5000001) =
    (false, true, true, false) := by decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文
第二十五条　违反本条例规定，未经水行政主管部门批准，擅自填堵、占用或者拆毁河流的故道、旧堤、原有工程设施的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a1a9421a53504d := inBand 1000000 10000000
theorem rule_ff808181a1440bbc01a1a9421a53504d (fen : Nat) :
    fine_ff808181a1440bbc01a1a9421a53504d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1a9421a53504d 999999, fine_ff808181a1440bbc01a1a9421a53504d 1000000, fine_ff808181a1440bbc01a1a9421a53504d 10000000, fine_ff808181a1440bbc01a1a9421a53504d 10000001) =
    (false, true, true, false) := by decide

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文
第三十一条　违反本条例规定，单位和个人有下列行为之一的，由市、县（区）人民政府城市管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者未采取补救措施的，对单位处一万元以上五万元以下罚款，对个人处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任：
（一）挖掘、穿凿、拆除、改动、损毁、拆卸、移动、占压海绵城市设施；
（二）对海绵城市设施倾倒餐厨垃圾、渣土、施工泥浆、粪便等易堵塞物。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818bd2739d018bec30beed6404 := inBand 1000000 5000000
theorem rule_ff8081818bd2739d018bec30beed6404 (fen : Nat) :
    fine_ff8081818bd2739d018bec30beed6404 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818bd2739d018bec30beed6404 999999, fine_ff8081818bd2739d018bec30beed6404 1000000, fine_ff8081818bd2739d018bec30beed6404 5000000, fine_ff8081818bd2739d018bec30beed6404 5000001) =
    (false, true, true, false) := by decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文
第四十五条　违反本办法规定，有下列情形之一的，由市、县（区）规划和自然资源主管部门责令改正，可以并处五千元以上五万元以下的罚款：
（一）未按时报送资料或者报送资料弄虚作假的；
（二）未按时申报报销资源储量的；
（三）未按时报送上年度采区回采率自检结果的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808081736ba74201744c66b5d40735 := inBand 500000 5000000
theorem rule_ff808081736ba74201744c66b5d40735 (fen : Nat) :
    fine_ff808081736ba74201744c66b5d40735 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808081736ba74201744c66b5d40735 499999, fine_ff808081736ba74201744c66b5d40735 500000, fine_ff808081736ba74201744c66b5d40735 5000000, fine_ff808081736ba74201744c66b5d40735 5000001) =
    (false, true, true, false) := by decide

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文
第二十条　违反本条例规定，在禁燃区、禁煤区未按照规定停止燃用高污染燃料的，由市、县（区）人民政府生态环境主管部门责令改正，对单位处二万元以上二十万元以下的罚款；对个人处二百元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8080816eea6bee016f0e1b10a0658e := inBand 2000000 20000000
theorem rule_ff8080816eea6bee016f0e1b10a0658e (fen : Nat) :
    fine_ff8080816eea6bee016f0e1b10a0658e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8080816eea6bee016f0e1b10a0658e 1999999, fine_ff8080816eea6bee016f0e1b10a0658e 2000000, fine_ff8080816eea6bee016f0e1b10a0658e 20000000, fine_ff8080816eea6bee016f0e1b10a0658e 20000001) =
    (false, true, true, false) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文
第十一条　业主大会筹备组应当自成立之日起三十日内组织召开首次业主大会会议。
业主委员会选举产生之日起七日内，业主大会筹备组应当向业主委员会移交业主名册等有关资料，其职责自行终止。
业主大会筹备组工作所需经费，由建设单位承担。
期限余量 · 「自成立之日起三十日内」
-/
def left_ff8080816ea719d7016eaf96bc6136d1 := remaining .day 30
theorem rule_ff8080816ea719d7016eaf96bc6136d1 (used : Nat) :
    (∃ r : Int, left_ff8080816ea719d7016eaf96bc6136d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816ea719d7016eaf96bc6136d1 .day 29, left_ff8080816ea719d7016eaf96bc6136d1 .day 30, left_ff8080816ea719d7016eaf96bc6136d1 .day 31, left_ff8080816ea719d7016eaf96bc6136d1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文
第十三条　公安机关交通管理部门接到电动车所有人申请后，对符合登记条件的，应当在受理申请之日起二个工作日内审核材料，办结登记，并发放号牌；对不符合登记条件的，应当向申请人说明不予登记的理由。
期限余量 · 「二个工作日内」
-/
def left_ff80818187c29b50018828a6286e1f59 := remaining .workday 2
theorem rule_ff80818187c29b50018828a6286e1f59 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b50018828a6286e1f59 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80818187c29b50018828a6286e1f59 .workday 1, left_ff80818187c29b50018828a6286e1f59 .workday 2, left_ff80818187c29b50018828a6286e1f59 .workday 3, left_ff80818187c29b50018828a6286e1f59 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文
第二十三条　变更在用电梯维保单位的，电梯使用单位应当自变更之日起五日内在电梯轿厢内明示更新后的维保信息，并在三十日内持合同原件等相关材料告知特种设备安全监督管理部门。
期限余量 · 「自变更之日起五日内」
-/
def left_ff808081736bb19d01744e13763d0e01 := remaining .day 5
theorem rule_ff808081736bb19d01744e13763d0e01 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01744e13763d0e01 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808081736bb19d01744e13763d0e01 .day 4, left_ff808081736bb19d01744e13763d0e01 .day 5, left_ff808081736bb19d01744e13763d0e01 .day 6, left_ff808081736bb19d01744e13763d0e01 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文
第三十八条　行政执法机关在收到人民代表大会常务委员会就违反本条例的行为提出的整改意见或者《法律监督书》后三十日内，将纠正的情况连同处理结果书面报告人民代表大会常务委员会。
期限余量 · 「三十日内」
-/
def left_ff808081736ba74201744c519d61069f := remaining .day 30
theorem rule_ff808081736ba74201744c519d61069f (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201744c519d61069f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba74201744c519d61069f .day 29, left_ff808081736ba74201744c519d61069f .day 30, left_ff808081736ba74201744c519d61069f .day 31, left_ff808081736ba74201744c519d61069f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文
第十一条　餐厨废弃物产生单位和个人应当与取得特许经营权的收集运输单位签订收运合同，同时向所在县（区）城市管理部门备案。备案事项发生变更的，应当自变更之日起十个工作日内办理变更手续。
期限余量 · 「自变更之日起十个工作日内」
-/
def left_ff8080817321d5560173460037981837 := remaining .workday 10
theorem rule_ff8080817321d5560173460037981837 (used : Nat) :
    (∃ r : Int, left_ff8080817321d5560173460037981837 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080817321d5560173460037981837 .workday 9, left_ff8080817321d5560173460037981837 .workday 10, left_ff8080817321d5560173460037981837 .workday 11, left_ff8080817321d5560173460037981837 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文
第二十六条　拒绝生态环境主管部门或者其他依照国家有关法律规定行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由市、县（区）人民政府生态环境主管部门或者其他依照国家有关法律规定行使监督管理权的部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808081736bb19d01744ca81c4f0a77 := inBand 1000000 10000000
theorem rule_ff808081736bb19d01744ca81c4f0a77 (fen : Nat) :
    fine_ff808081736bb19d01744ca81c4f0a77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081736bb19d01744ca81c4f0a77 999999, fine_ff808081736bb19d01744ca81c4f0a77 1000000, fine_ff808081736bb19d01744ca81c4f0a77 10000000, fine_ff808081736bb19d01744ca81c4f0a77 10000001) =
    (false, true, true, false) := by decide

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文
第三十四条　违反本条例规定，在恒山风景名胜区内进行下列活动的，由恒山风景名胜区管理机构责令停止违法行为，没收违法所得；造成损失的，依法承担赔偿责任：
（一）擅自采集野生药材；
（二）在禁牧区放牧；
（三）擅自捶拓碑碣石刻；
（四）在非指定地点吸烟。
有前款第一、二、三项行为的，可并处一百元以上五百元以下的罚款；情节严重的，可并处五百元以上一万元以下的罚款。有前款第四项行为的，并处五十元的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808081713927d101716358eaae34ee := inBand 10000 50000
theorem rule_ff808081713927d101716358eaae34ee (fen : Nat) :
    fine_ff808081713927d101716358eaae34ee fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081713927d101716358eaae34ee 9999, fine_ff808081713927d101716358eaae34ee 10000, fine_ff808081713927d101716358eaae34ee 50000, fine_ff808081713927d101716358eaae34ee 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
