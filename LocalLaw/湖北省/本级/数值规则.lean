import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文
第二十九条　专利管理部门可以采用下列方式处理专利侵权纠纷：
（一）认定侵权行为成立的，责令侵权人立即停止侵权行为；
（二）认定侵权行为不成立的，驳回请求；
（三）专利权被宣告无效，或者请求人撤回请求的，作出撤销案件的决定。
专利管理部门责令停止侵权行为，当事人不服的，可以自收到处理决定之日起十五日内向人民法院起诉；侵权人期满不起诉又不停止侵权行为的，专利管理部门可以申请人民法院强制执行。
期限余量 · 「自收到处理决定之日起十五日内」
-/
def left_4028abcc612777930161282eb55d721f := remaining .day 15
theorem rule_4028abcc612777930161282eb55d721f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282eb55d721f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282eb55d721f .day 14, left_4028abcc612777930161282eb55d721f .day 15, left_4028abcc612777930161282eb55d721f .day 16, left_4028abcc612777930161282eb55d721f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文
第五十八条　违反本条例第二十五条第二款，按照下列规定予以处罚：
（一）使用剧毒、高毒、高残留农药（含除草剂、生长调节剂）的，由农业农村主管部门责令改正，对单位处5万元以上10万元以下罚款，对个人处5千元以上1万元以下罚款；
（二）超过标准使用农药、化肥等农业投入品的，由农业农村主管部门责令改正，对单位处1万元以上5万元以下罚款，对个人处1千元以上5千元以下罚款；情节严重的，对单位处5万元以上10万元以下罚款，对个人处5千元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081818160c35a01816128d4630387 := inBand 1000000 5000000
theorem rule_ff8081818160c35a01816128d4630387 (fen : Nat) :
    fine_ff8081818160c35a01816128d4630387 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818160c35a01816128d4630387 999999, fine_ff8081818160c35a01816128d4630387 1000000, fine_ff8081818160c35a01816128d4630387 5000000, fine_ff8081818160c35a01816128d4630387 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文
第十三条　申请交通建设项目开工必须具备以下条件：
（一）项目法人已经设立；
（二）项目初步设计及总概算已经批复；
（三）项目资本金已经落实；
（四）施工图可满足连续施工需要；
（五）土地审批手续、征地拆迁等工作基本完成；
（六）施工、监理合同已经签订；
（七）工程质量监督、环保措施已经落实。
符合上述开工条件的，交通主管部门应当在收到开工报告之日起15日内予以批复。
期限余量 · 「15日内」
-/
def left_4028abcc612777930161286a77142905 := remaining .day 15
theorem rule_4028abcc612777930161286a77142905 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286a77142905 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161286a77142905 .day 14, left_4028abcc612777930161286a77142905 .day 15, left_4028abcc612777930161286a77142905 .day 16, left_4028abcc612777930161286a77142905 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文
第二十八条　具备临床移植资质的医疗机构应当建立专门档案，完整记录人体器官获取、移植等情况，并在七个工作日内向省人民政府卫生健康主管部门和省红十字会报告。
期限余量 · 「七个工作日内」
-/
def left_ff808181927f0e7b019487ad84c25aaf := remaining .workday 7
theorem rule_ff808181927f0e7b019487ad84c25aaf (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019487ad84c25aaf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f0e7b019487ad84c25aaf .workday 6, left_ff808181927f0e7b019487ad84c25aaf .workday 7, left_ff808181927f0e7b019487ad84c25aaf .workday 8, left_ff808181927f0e7b019487ad84c25aaf .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文
第二十一条　经营性人力资源服务机构设立分支机构、变更登记事项、终止经营活动的，应当自市场主体登记办理完毕之日起十五日内，书面报告所在地人力资源和社会保障主管部门。
期限余量 · 「自市场主体登记办理完毕之日起十五日内」
-/
def left_ff80808175265dd401768cfa583d0e06 := remaining .day 15
theorem rule_ff80808175265dd401768cfa583d0e06 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401768cfa583d0e06 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd401768cfa583d0e06 .day 14, left_ff80808175265dd401768cfa583d0e06 .day 15, left_ff80808175265dd401768cfa583d0e06 .day 16, left_ff80808175265dd401768cfa583d0e06 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文
第十八条　省人民代表大会常务委员会工作机构应当自代表建议、批评和意见交办之日起三十日内将交办情况书面告知代表。
期限余量 · 「自代表建议、批评和意见交办之日起三十日内」
-/
def left_4028abcc612777930161286f70df2d95 := remaining .day 30
theorem rule_4028abcc612777930161286f70df2d95 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286f70df2d95 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286f70df2d95 .day 29, left_4028abcc612777930161286f70df2d95 .day 30, left_4028abcc612777930161286f70df2d95 .day 31, left_4028abcc612777930161286f70df2d95 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文
第六条　省人大常委会代表工作机构根据代表约见申请的内容，及时联系协调相关机关，制定约见方案，组织安排约见；不宜安排约见的，应当在收到约见申请后七个工作日内向代表作出说明。多位代表同时对同一国家机关负责人提出约见的，可以合并安排。
根据约见内容，约见活动可以邀请省人大相关专门委员会负责人和有关新闻媒体参加。
期限余量 · 「七个工作日内」
-/
def left_4028abcc61277793016127f995293a50 := remaining .workday 7
theorem rule_4028abcc61277793016127f995293a50 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f995293a50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016127f995293a50 .workday 6, left_4028abcc61277793016127f995293a50 .workday 7, left_4028abcc61277793016127f995293a50 .workday 8, left_4028abcc61277793016127f995293a50 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文
第六十四条　常务委员会批准的地方性法规、自治条例和单行条例由报请批准的人民代表大会常务委员会发布公告予以公布，并在公布之日起七日内，将有关备案材料送省人民代表大会常务委员会。
期限余量 · 「七日内」
-/
def left_ff8081818a1cb3c3018a21b8bebf1229 := remaining .day 7
theorem rule_ff8081818a1cb3c3018a21b8bebf1229 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb3c3018a21b8bebf1229 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818a1cb3c3018a21b8bebf1229 .day 6, left_ff8081818a1cb3c3018a21b8bebf1229 .day 7, left_ff8081818a1cb3c3018a21b8bebf1229 .day 8, left_ff8081818a1cb3c3018a21b8bebf1229 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文
第四十四条　行业组织违反本条例第十三条规定，制定排除或者限制价格竞争的规则、决定、通知的，由省人民政府价格主管部门责令限期改正；逾期不改正的，处20万元以上50万元以下罚款；情节严重的，由登记管理机关依法撤销登记。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def fine_4028abcc61277793016128045a0545f6 := inBand 20000000 50000000
theorem rule_4028abcc61277793016128045a0545f6 (fen : Nat) :
    fine_4028abcc61277793016128045a0545f6 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_4028abcc61277793016128045a0545f6 19999999, fine_4028abcc61277793016128045a0545f6 20000000, fine_4028abcc61277793016128045a0545f6 50000000, fine_4028abcc61277793016128045a0545f6 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文
第四十七条　国家出资企业应当按照产权权属关系向履行出资人职责的机构申请办理国有资产产权登记，如实反映本企业国有资产经营情况。
履行出资人职责的机构收到国家出资企业提交的符合产权登记规定的全部文件、资料后，在10日内作出核准产权登记或者不准予产权登记的决定；对不予登记的，应当自作出决定之日起3日内通知登记申请人，并说明原因。
期限余量 · 「自作出决定之日起3日内」
-/
def left_ff8081817b826c87017b86f076b6094d := remaining .day 3
theorem rule_ff8081817b826c87017b86f076b6094d (used : Nat) :
    (∃ r : Int, left_ff8081817b826c87017b86f076b6094d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817b826c87017b86f076b6094d .day 2, left_ff8081817b826c87017b86f076b6094d .day 3, left_ff8081817b826c87017b86f076b6094d .day 4, left_ff8081817b826c87017b86f076b6094d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文
第二十七条　企业和职工双方均有权提出工资集体协商要求。职工、企业工会认为需要与企业进行工资集体协商的，由工会听取职工的意见和建议后，及时向企业书面提出工资分配、调整机制以及支付方式等事项的集体协商要求，企业应当在二十日内予以书面答复，并以适当形式与企业工会进行充分协商。
企业工会应当督促企业建立和落实流动从业职工工资支付保障制度，把流动从业职工工资纳入集体合同和工资集体协商内容。
地方总工会、产业工会以及基层工会联合组织可以委派工作人员或者法律、财会等专业人员帮助、指导职工方进行协商。
期限余量 · 「二十日内」
-/
def left_ff808181927f0e7b019614a1b28b54c8 := remaining .day 20
theorem rule_ff808181927f0e7b019614a1b28b54c8 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019614a1b28b54c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b019614a1b28b54c8 .day 19, left_ff808181927f0e7b019614a1b28b54c8 .day 20, left_ff808181927f0e7b019614a1b28b54c8 .day 21, left_ff808181927f0e7b019614a1b28b54c8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文
第二十三条　企业工会组织职工和职工代表对企业公开的事项进行监督，提出意见和建议，并及时反馈厂务公开主要责任人。
厂务公开主要责任人对企业工会的意见和建议，应当在三十日内给予答复或者说明，对需要整改的事项应当采取措施及时整改，并接受职工监督。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b019614a1fbd254cb := remaining .day 30
theorem rule_ff808181927f0e7b019614a1fbd254cb (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019614a1fbd254cb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b019614a1fbd254cb .day 29, left_ff808181927f0e7b019614a1fbd254cb .day 30, left_ff808181927f0e7b019614a1fbd254cb .day 31, left_ff808181927f0e7b019614a1fbd254cb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文
第二十条　有关行政机关收到举报、投诉后，应当在5个工作日内作出受理或者不受理的决定。决定受理的，应当限时作出处理决定；决定不予受理的，应当向举报、投诉者说明理由；对应当由其他机关受理的举报、投诉，一般自收到举报、投诉之日起3个工作日内移送其他有权受理的机关。
涉及两个以上行政机关有权受理的举报、投诉事项，由先收到举报、投诉的行政机关处理，也可以会同有关行政机关处理。
期限余量 · 「自收到举报、投诉之日起3个工作日内」
-/
def left_4028abcc6127779301612805477546e5 := remaining .workday 3
theorem rule_4028abcc6127779301612805477546e5 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612805477546e5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612805477546e5 .workday 2, left_4028abcc6127779301612805477546e5 .workday 3, left_4028abcc6127779301612805477546e5 .workday 4, left_4028abcc6127779301612805477546e5 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文
第四十五条　违反本条例第十二条第三款规定，在茶叶种植过程中使用剧毒、高毒、高残留农药（含除草剂、生长调节剂），或者超范围、超标准使用农药（含除草剂、生长调节剂）、肥料等农业投入品的，由农业农村主管部门责令改正，使用者为单位的，处5万元以上10万元以下罚款；使用者为个人的，处1千元以上5千元以下罚款，情节严重的，处5千元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff808081777d0c940177c9e837d14b21 := inBand 5000000 10000000
theorem rule_ff808081777d0c940177c9e837d14b21 (fen : Nat) :
    fine_ff808081777d0c940177c9e837d14b21 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808081777d0c940177c9e837d14b21 4999999, fine_ff808081777d0c940177c9e837d14b21 5000000, fine_ff808081777d0c940177c9e837d14b21 10000000, fine_ff808081777d0c940177c9e837d14b21 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文
第三十条　政府信息资源应当向社会公开，除法律、法规和规章另有规定外，有关单位应当在信息发生或者变更后20日内在政府公共信息网上发布，供单位和个人无偿查询。
期限余量 · 「20日内」
-/
def left_ff8081817b8269ff017b86cda3b30bb7 := remaining .day 20
theorem rule_ff8081817b8269ff017b86cda3b30bb7 (used : Nat) :
    (∃ r : Int, left_ff8081817b8269ff017b86cda3b30bb7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817b8269ff017b86cda3b30bb7 .day 19, left_ff8081817b8269ff017b86cda3b30bb7 .day 20, left_ff8081817b8269ff017b86cda3b30bb7 .day 21, left_ff8081817b8269ff017b86cda3b30bb7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文
第十八条　各级全面深化改革领导机构应当制定全面深化改革工作中长期规划和年度计划，统筹长远目标和阶段性任务。具体改革工作应当制定内容明确、具有针对性和可操作性的方案。
重大改革方案应当报送本级全面深化改革领导机构审定，一般性改革方案应当报送本级改革专项领导机构审定。所有改革规划、计划、方案和其他相关文件，应当于通过之日起三十日内报送本级全面深化改革领导机构和上级主管单位备案。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016128044aff45e9 := remaining .day 30
theorem rule_4028abcc61277793016128044aff45e9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128044aff45e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128044aff45e9 .day 29, left_4028abcc61277793016128044aff45e9 .day 30, left_4028abcc61277793016128044aff45e9 .day 31, left_4028abcc61277793016128044aff45e9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文
第四十四条　公共图书馆应当在显著位置设立读者意见箱（簿），公开监督电话，开设网上投诉渠道，接受社会监督。
公共图书馆应当自收到意见或者投诉之日起五个工作日内将答复意见或者处理情况向提出意见的人员或者投诉人反馈。
期限余量 · 「自收到意见或者投诉之日起五个工作日内」
-/
def left_ff8081818364d90301840cba12317ed1 := remaining .workday 5
theorem rule_ff8081818364d90301840cba12317ed1 (used : Nat) :
    (∃ r : Int, left_ff8081818364d90301840cba12317ed1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818364d90301840cba12317ed1 .workday 4, left_ff8081818364d90301840cba12317ed1 .workday 5, left_ff8081818364d90301840cba12317ed1 .workday 6, left_ff8081818364d90301840cba12317ed1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文
第十八条　招标人和中标人应当自中标通知书发出之日起三十日内订立书面合同，合同的标的、价款、质量、履约期限等主要条款应当与招标文件和中标人的投标文件一致，不得另行签订背离合同实质性内容的其他协议。
期限余量 · 「自中标通知书发出之日起三十日内」
-/
def left_ff8081817b826eb8017b86d649670868 := remaining .day 30
theorem rule_ff8081817b826eb8017b86d649670868 (used : Nat) :
    (∃ r : Int, left_ff8081817b826eb8017b86d649670868 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b826eb8017b86d649670868 .day 29, left_ff8081817b826eb8017b86d649670868 .day 30, left_ff8081817b826eb8017b86d649670868 .day 31, left_ff8081817b826eb8017b86d649670868 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文
第十一条　公路调整为城市道路的，应当由所在地市（县）人民政府提出调整意见，按照国家和省规定办理，并自调整之日起十日内办理移交手续。所在地市（县）人民政府应当确定有关部门接收并履行管理和养护职责。
期限余量 · 「自调整之日起十日内」
-/
def left_4028abcc61277793016128921c7748bd := remaining .day 10
theorem rule_4028abcc61277793016128921c7748bd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128921c7748bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128921c7748bd .day 9, left_4028abcc61277793016128921c7748bd .day 10, left_4028abcc61277793016128921c7748bd .day 11, left_4028abcc61277793016128921c7748bd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文
第三十七条　设立养老机构，应当依法办理登记。养老机构登记后即可开展服务活动，并按照规定及时向民政部门备案。对已备案的养老机构，民政部门应当自备案之日起二十个工作日内进行现场检查，并核实备案信息。对未备案的养老机构，民政部门应当自发现其收住老年人之日起二十个工作日内进行现场检查，并督促其及时备案。
县级以上人民政府民政部门应当加强对养老机构的服务安全和质量的现场监督检查。
养老机构应当配备与其运营服务相适应的设施设备、工作人员，并根据服务类型、照护要求、服务对象数量等因素，配备符合条件的养老护理员。从事医疗、教育、社会工作等服务的专业技术人员，应当依法具有相应的专业技术资格。
期限余量 · 「自发现其收住老年人之日起二十个工作日内」
-/
def left_ff8081819aedd63e019b0c78ae6259ed := remaining .workday 20
theorem rule_ff8081819aedd63e019b0c78ae6259ed (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b0c78ae6259ed .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819aedd63e019b0c78ae6259ed .workday 19, left_ff8081819aedd63e019b0c78ae6259ed .workday 20, left_ff8081819aedd63e019b0c78ae6259ed .workday 21, left_ff8081819aedd63e019b0c78ae6259ed .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文
第二十八条　被审计对象应当自审计报告送达之日起三十日内，按照问题类型制定分类整改方案，明确整改期限和措施，报送内部审计机构。
被审计对象应当按照整改方案进行整改，并将整改结果书面报送内部审计机构。
期限余量 · 「自审计报告送达之日起三十日内」
-/
def left_ff808181927f093101929ee820855f74 := remaining .day 30
theorem rule_ff808181927f093101929ee820855f74 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101929ee820855f74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f093101929ee820855f74 .day 29, left_ff808181927f093101929ee820855f74 .day 30, left_ff808181927f093101929ee820855f74 .day 31, left_ff808181927f093101929ee820855f74 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文
第三十三条　违反本条例第八条第二款规定的，由农业（农业机械）主管部门责令停止违法行为，没收违法所得，可处500元以上2000元以下的罚款；情节严重的，处2000元以上3万元以下的罚款。对滥用农业机械推广鉴定证书和标志的，注销其农业机械推广鉴定证书和标志，并予以公告。
罚款区间 · 「2000元以上3万元以下的罚款」
-/
def fine_ff8081817b8269ff017b86f425bd0ec2 := inBand 200000 3000000
theorem rule_ff8081817b8269ff017b86f425bd0ec2 (fen : Nat) :
    fine_ff8081817b8269ff017b86f425bd0ec2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (fine_ff8081817b8269ff017b86f425bd0ec2 199999, fine_ff8081817b8269ff017b86f425bd0ec2 200000, fine_ff8081817b8269ff017b86f425bd0ec2 3000000, fine_ff8081817b8269ff017b86f425bd0ec2 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文
第二十八条　违反本条例规定，未经批准擅自从境外引进农业生物物种的，由县级以上人民政府有关部门按照职责分工，没收引进的外来物种，并处5万元以上25万元以下罚款。
罚款区间 · 「5万元以上25万元以下罚款」
-/
def fine_ff8081819ff54a6401a040d4a0737df8 := inBand 5000000 25000000
theorem rule_ff8081819ff54a6401a040d4a0737df8 (fen : Nat) :
    fine_ff8081819ff54a6401a040d4a0737df8 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040d4a0737df8 4999999, fine_ff8081819ff54a6401a040d4a0737df8 5000000, fine_ff8081819ff54a6401a040d4a0737df8 25000000, fine_ff8081819ff54a6401a040d4a0737df8 25000001) =
    (false, true, true, false) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文
第五十九条　违反本条例第二十五条规定，农产品生产者未按照农药标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项、安全间隔期使用农药的，由农业农村主管部门责令改正；对单位处5万元以上10万元以下罚款；对个人处500元以上1万元以下罚款。
未按照兽药安全使用规定使用兽药的，由农业农村主管部门责令改正，对单位处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff808181927f0e7b01961498dbbc543d := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01961498dbbc543d (fen : Nat) :
    fine_ff808181927f0e7b01961498dbbc543d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01961498dbbc543d 999999, fine_ff808181927f0e7b01961498dbbc543d 1000000, fine_ff808181927f0e7b01961498dbbc543d 5000000, fine_ff808181927f0e7b01961498dbbc543d 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文
第九条　确认供养对象，应当按照下列程序办理：
（一）由农村居民本人或者受委托人向户籍所在地的乡镇人民政府、街道办事处提出申请。本人申请有困难的，可以由村（居）民委员会代为提出申请。
（二）乡镇人民政府、街道办事处应当自受理申请之日起十日内，对申请人的家庭状况、经济条件等进行核实，提出审核意见，并委托村（居）民委员会进行民主评议。对符合条件的，在申请人所在村（社区）进行公告，公告期不少于七日。无重大异议的，将审核意见和有关材料报送县级人民政府民政部门。
（三）县级人民政府民政部门应当自收到审核意见之日起十五日内作出审批决定。对符合条件的，予以批准；对不符合条件不予批准的，应当向申请人书面说明理由。
申请人认为本人符合农村五保供养条件，未获批准的，可以向审核、审批机关申请复查。审核、审批机关应当自收到复查申请之日起十五日内作出复查决定。
期限余量 · 「自受理申请之日起十日内」
-/
def left_ff8080816facb59c016fb28079900b09 := remaining .day 10
theorem rule_ff8080816facb59c016fb28079900b09 (used : Nat) :
    (∃ r : Int, left_ff8080816facb59c016fb28079900b09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816facb59c016fb28079900b09 .day 9, left_ff8080816facb59c016fb28079900b09 .day 10, left_ff8080816facb59c016fb28079900b09 .day 11, left_ff8080816facb59c016fb28079900b09 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文
第三十七条　违反本条例规定，超过限定的荷载标准擅自在村道上行驶的，责令停止违法行为，并处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_4028abcc6127779301612805de2c478b := inBand 50000 500000
theorem rule_4028abcc6127779301612805de2c478b (fen : Nat) :
    fine_4028abcc6127779301612805de2c478b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc6127779301612805de2c478b 49999, fine_4028abcc6127779301612805de2c478b 50000, fine_4028abcc6127779301612805de2c478b 500000, fine_4028abcc6127779301612805de2c478b 500001) =
    (false, true, true, false) := by decide

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文
第三十一条　违反本条例第二十六条规定，设计和施工方案未经审核擅自开工建设的，由农业农村主管部门责令限期改正；逾期不改正的，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_ff8081819ff541ea01a040d44a3351fb := inBand 500000 3000000
theorem rule_ff8081819ff541ea01a040d44a3351fb (fen : Nat) :
    fine_ff8081819ff541ea01a040d44a3351fb fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040d44a3351fb 499999, fine_ff8081819ff541ea01a040d44a3351fb 500000, fine_ff8081819ff541ea01a040d44a3351fb 3000000, fine_ff8081819ff541ea01a040d44a3351fb 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文
第四十六条　以家庭承包方式承包农村土地的，发包方应当自承包合同生效之日起三十日内，将土地承包方案、承包合同等材料报乡级土地承包经营管理机构；乡级土地承包经营管理机构对报送的材料应当在三十日内初审，并报县级以上人民政府土地承包经营管理部门予以审核，符合条件的，县级以上人民政府应当在三十日内颁发土地承包经营权证。
以招标、拍卖、公开协商等方式承包荒山、荒沟、荒丘、荒滩等农村土地的，经本人申请，依法审核登记，由县级以上人民政府三十日内颁发土地承包经营权证。
颁发土地承包经营权证等证书，除按照规定收取证书工本费外，不得收取其他费用。
期限余量 · 「自承包合同生效之日起三十日内」
-/
def left_4028abcc61277793016128118dcf5206 := remaining .day 30
theorem rule_4028abcc61277793016128118dcf5206 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128118dcf5206 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128118dcf5206 .day 29, left_4028abcc61277793016128118dcf5206 .day 30, left_4028abcc61277793016128118dcf5206 .day 31, left_4028abcc61277793016128118dcf5206 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文
第二十四条　对涉及农民负担的恶性案件、严重群体性事件或者造成重大影响的其他案（事）件，实行报告制度。案（事）件发生地政府及其有关部门应当立即核实并在1小时内向上一级政府及其有关部门报告，逐级上报到省政府的时间距事件发生不得超过3小时，不得迟报、谎报、瞒报和漏报。特殊情况下，可越级上报。
案（事）件发生地的市、州和县级农民负担主管部门应当会同监察等部门对案（事）件进行调查，向本级人民政府提出处理建议，并于45日内向省农民负担主管部门上报处理结果。省农民负担主管部门视案（事）件的具体情形，可以会同同级监察等部门直接调查下级管辖的涉及农民负担案（事）件，并提出处理建议。
期限余量 · 「45日内」
-/
def left_4028abcc612777930161280d24a74d9d := remaining .day 45
theorem rule_4028abcc612777930161280d24a74d9d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280d24a74d9d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_4028abcc612777930161280d24a74d9d .day 44, left_4028abcc612777930161280d24a74d9d .day 45, left_4028abcc612777930161280d24a74d9d .day 46, left_4028abcc612777930161280d24a74d9d .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文
第三十三条　违反本条例，在安全区挖塘、取土、烧砖或擅自爆破、打井、钻探或侵占分洪预留地等行为的，由分洪区管理部门批评教育，责令其停止违法行为，予以恢复、退还，并可对单位处一千元以上一万元以下，对个人处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808081777d0c940177c9df286f4abe := inBand 10000 100000
theorem rule_ff808081777d0c940177c9df286f4abe (fen : Nat) :
    fine_ff808081777d0c940177c9df286f4abe fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808081777d0c940177c9df286f4abe 9999, fine_ff808081777d0c940177c9df286f4abe 10000, fine_ff808081777d0c940177c9df286f4abe 100000, fine_ff808081777d0c940177c9df286f4abe 100001) =
    (false, true, true, false) := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文
第四十四条　违反本条例第三十九条第二款规定，货主或者承运人未向指定通道或者动物防疫检查站申报查验的，由县级以上人民政府农业农村主管部门处5千元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081817dc68c03017ddc23494f2372 := inBand 1000000 5000000
theorem rule_ff8081817dc68c03017ddc23494f2372 (fen : Nat) :
    fine_ff8081817dc68c03017ddc23494f2372 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817dc68c03017ddc23494f2372 999999, fine_ff8081817dc68c03017ddc23494f2372 1000000, fine_ff8081817dc68c03017ddc23494f2372 5000000, fine_ff8081817dc68c03017ddc23494f2372 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文
第十五条　劳动和社会保障行政部门查处违反劳动和社会保障法律、法规行为，应当自立案之日起30日内结案；情况复杂确实需要延长的，经劳动和社会保障行政部门负责人批准，可以适当延长，但延长期限不得超过30日。
期限余量 · 「自立案之日起30日内」
-/
def left_4028abcc6127779301612802ad46444c := remaining .day 30
theorem rule_4028abcc6127779301612802ad46444c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802ad46444c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612802ad46444c .day 29, left_4028abcc6127779301612802ad46444c .day 30, left_4028abcc6127779301612802ad46444c .day 31, left_4028abcc6127779301612802ad46444c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文
第十五条　县乡两级人民代表大会代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会代表总名额依法重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff808181791bc99d01795f7cd4881f04 := remaining .day 30
theorem rule_ff808181791bc99d01795f7cd4881f04 (used : Nat) :
    (∃ r : Int, left_ff808181791bc99d01795f7cd4881f04 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181791bc99d01795f7cd4881f04 .day 29, left_ff808181791bc99d01795f7cd4881f04 .day 30, left_ff808181791bc99d01795f7cd4881f04 .day 31, left_ff808181791bc99d01795f7cd4881f04 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文
第三十一条　司法鉴定机构应当在与委托人约定的鉴定时限内完成鉴定；没有约定鉴定时限的，应当自鉴定委托受理之日起三十个工作日内完成鉴定。
期限余量 · 「自鉴定委托受理之日起三十个工作日内」
-/
def left_2c90e5b96c128b4c016cb867ecbd0f4c := remaining .workday 30
theorem rule_2c90e5b96c128b4c016cb867ecbd0f4c (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016cb867ecbd0f4c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_2c90e5b96c128b4c016cb867ecbd0f4c .workday 29, left_2c90e5b96c128b4c016cb867ecbd0f4c .workday 30, left_2c90e5b96c128b4c016cb867ecbd0f4c .workday 31, left_2c90e5b96c128b4c016cb867ecbd0f4c .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文
第二十三条　对报送备案的规范性文件，备案审查工作机构应当自接收登记之日起五日内，按照程序分送有关专工委进行审查，并开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送有关专工委审查。
期限余量 · 「自接收登记之日起五日内」
-/
def left_ff808181927f127601941b8b4dd17aa8 := remaining .day 5
theorem rule_ff808181927f127601941b8b4dd17aa8 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941b8b4dd17aa8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f127601941b8b4dd17aa8 .day 4, left_ff808181927f127601941b8b4dd17aa8 .day 5, left_ff808181927f127601941b8b4dd17aa8 .day 6, left_ff808181927f127601941b8b4dd17aa8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文
第十九条　人大常委会对重大事项作出的决议、决定或者提出的意见、建议，在闭会后十五日内通过报刊、网络等媒体向社会公布。
人大常委会作出的决议、决定在人大常委会公报上刊登。
期限余量 · 「十五日内」
-/
def left_4028abcc6127779301612891409d47ea := remaining .day 15
theorem rule_4028abcc6127779301612891409d47ea (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612891409d47ea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612891409d47ea .day 14, left_4028abcc6127779301612891409d47ea .day 15, left_4028abcc6127779301612891409d47ea .day 16, left_4028abcc6127779301612891409d47ea .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文
第二十一条　违反本条例规定，格式条款提供者不按规定备案或者对应当修改的格式条款逾期不作修改的，由市场监督管理部门予以警告，责令限期备案、停止使用；拒不改正的，处以一千元以上三万元以下罚款，并可将其违法情况向社会公布。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def fine_ff808081777d07c50177c9d1c7744fd2 := inBand 100000 3000000
theorem rule_ff808081777d07c50177c9d1c7744fd2 (fen : Nat) :
    fine_ff808081777d07c50177c9d1c7744fd2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff808081777d07c50177c9d1c7744fd2 99999, fine_ff808081777d07c50177c9d1c7744fd2 100000, fine_ff808081777d07c50177c9d1c7744fd2 3000000, fine_ff808081777d07c50177c9d1c7744fd2 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文
第四十八条　对不按批准用途使用国有土地的，对依法收回国有土地使用权当事人拒不交出的，对在土地利用总体规划制定前已建的不符合土地利用总体规划确定的用途的建筑物、构筑物进行重建、扩建的，县以上土地行政主管部门责令其限期改正，并可处以每平方米5元以上30元以下的罚款，逾期不改正的，按非法占用土地处理。
罚款区间 · 「5元以上30元以下的罚款」
-/
def fine_4028abcc6127779301612857485c1698 := inBand 500 3000
theorem rule_4028abcc6127779301612857485c1698 (fen : Nat) :
    fine_4028abcc6127779301612857485c1698 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2500 :=
  offset_iff 500 3000 fen (by decide)
example : (fine_4028abcc6127779301612857485c1698 499, fine_4028abcc6127779301612857485c1698 500, fine_4028abcc6127779301612857485c1698 3000, fine_4028abcc6127779301612857485c1698 3001) =
    (false, true, true, false) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文
第三十一条　县级以上人民政府生态环境主管部门应当将土壤污染物含量达到或者超过限值的地块纳入污染地块名单，报告本级人民政府和上一级生态环境主管部门，并依法向社会公布。
县级以上人民政府生态环境主管部门应当将污染地块的污染情况通报土地权属登记部门；土地权属登记部门应当自收到通报之日起十五日内载入土地登记文件档案，并为公众提供免费查询服务。
期限余量 · 「自收到通报之日起十五日内」
-/
def left_ff8080816facb59c016fb295a9350cc4 := remaining .day 15
theorem rule_ff8080816facb59c016fb295a9350cc4 (used : Nat) :
    (∃ r : Int, left_ff8080816facb59c016fb295a9350cc4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816facb59c016fb295a9350cc4 .day 14, left_ff8080816facb59c016fb295a9350cc4 .day 15, left_ff8080816facb59c016fb295a9350cc4 .day 16, left_ff8080816facb59c016fb295a9350cc4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文
第十二条　省外地方金融组织在本省设立分支机构开展业务的，应当依法经省地方金融监督管理部门批准，并定期报告规定事项，接受监督管理；本省地方金融组织在省外设立分支机构的，应当自分支机构设立之日起三十日内，将有关情况报告省地方金融监督管理部门。
国家对地方金融组织开展经营活动有区域限制和规定的，从其规定。
期限余量 · 「自分支机构设立之日起三十日内」
-/
def left_ff808181791b807701795f72f2a52050 := remaining .day 30
theorem rule_ff808181791b807701795f72f2a52050 (used : Nat) :
    (∃ r : Int, left_ff808181791b807701795f72f2a52050 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181791b807701795f72f2a52050 .day 29, left_ff808181791b807701795f72f2a52050 .day 30, left_ff808181791b807701795f72f2a52050 .day 31, left_ff808181791b807701795f72f2a52050 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文
第二十六条　勘查、开采矿产资源或者从事工程建设造成地质环境破坏或者诱发地质灾害的，由自然资源主管部门责令限期恢复、治理；逾期不恢复、不治理或者治理不符合要求的，由责令限期治理的自然资源主管部门组织治理，所需费用由责任单位承担，处10万元以上50万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def fine_ff8081819ff54a6401a040d0dffd7dab := inBand 10000000 50000000
theorem rule_ff8081819ff54a6401a040d0dffd7dab (fen : Nat) :
    fine_ff8081819ff54a6401a040d0dffd7dab fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040d0dffd7dab 9999999, fine_ff8081819ff54a6401a040d0dffd7dab 10000000, fine_ff8081819ff54a6401a040d0dffd7dab 50000000, fine_ff8081819ff54a6401a040d0dffd7dab 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文
第十条　登记管理机关应当自颁发矿产资源勘查许可证之日起10日内，将登记发证项目的名称、探矿权人、区块范围和矿产资源勘查许可证期限等事项，通知勘查项目所在地的地质矿产管理部门。
登记管理机关应当定期公告勘查登记发证情况。
期限余量 · 「自颁发矿产资源勘查许可证之日起10日内」
-/
def left_ff8080816eb1afb8016eb4b7b88e1793 := remaining .day 10
theorem rule_ff8080816eb1afb8016eb4b7b88e1793 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eb4b7b88e1793 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016eb4b7b88e1793 .day 9, left_ff8080816eb1afb8016eb4b7b88e1793 .day 10, left_ff8080816eb1afb8016eb4b7b88e1793 .day 11, left_ff8080816eb1afb8016eb4b7b88e1793 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文
第三十八条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业、村民住宅建设的，应当按照下列程序办理乡村建设规划许可证：
（一）申请人持有关材料向所在地的乡镇人民政府提交申请；
（二）乡镇人民政府自受理申请之日起10日内提出初审意见，报县级人民政府城乡规划主管部门审查；
（三）受理申请的机关自收到初审意见之日起10日内作出决定。符合条件的，核发乡村建设规划许可证。
使用原有宅基地进行村民住宅建设的，可由县级人民政府城乡规划主管部门委托乡镇人民政府自受理申请之日起10日内作出决定。符合条件的，核发乡村建设规划许可证。
期限余量 · 「自收到初审意见之日起10日内」
-/
def left_4028abcc612777930161286dde682c25 := remaining .day 10
theorem rule_4028abcc612777930161286dde682c25 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286dde682c25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161286dde682c25 .day 9, left_4028abcc612777930161286dde682c25 .day 10, left_4028abcc612777930161286dde682c25 .day 11, left_4028abcc612777930161286dde682c25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文
第四十二条　有下列行为之一的，由市容环卫主管部门或者依法确定的其他行政管理部门按照下列规定予以处理：
（一）违反第十八条第二款、第十九条第一项、第二十五条第二款规定的，责令予以清理或者清除，可以并处警告、10元以上200元以下罚款；
（二）违反第十条第三款、第四款、第十一条第三款、第十七条第三款、第三十二条第二款规定的，责令改正，拒不改正的，可以并处50元以上500元以下罚款；
（三）违反第十四条规定的，责令停止违法行为，处20元以上1000元以下罚款；
（四）违反第十一条第一款、第二十六条规定的，责令改正，可以并处500元以上3000元以下罚款；
（五）违反第十七条第一款规定的，责令限期改正，可以并处1000元以上2万元以下罚款，逾期未改正的，申请人民法院强制拆除；
（六）违反第十五条第二款规定，造成泄漏、遗撒及污染路面的，责令清除路面污染物，并处2000元以上2万元以下罚款；拒不清除路面污染物的，车辆不得上道路行驶；
（七）违反第三十一条第二款、第三十四条规定的，责令限期改正，情节严重的，可以并处环境卫生设施建设费或者设施造价二倍以下罚款；其中，擅自拆除生活垃圾处理设施的，依照《中华人民共和国生态环境法典》等有关法律法规规定予以处罚；
（八）违反第二十五条第一款规定的，责令限期处理，逾期不处理的，予以没收。
罚款区间 · 「1000元以上2万元以下罚款」
-/
def fine_ff8081819ff54ab801a040cf54a14573 := inBand 100000 2000000
theorem rule_ff8081819ff54ab801a040cf54a14573 (fen : Nat) :
    fine_ff8081819ff54ab801a040cf54a14573 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040cf54a14573 99999, fine_ff8081819ff54ab801a040cf54a14573 100000, fine_ff8081819ff54ab801a040cf54a14573 2000000, fine_ff8081819ff54ab801a040cf54a14573 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文
第五十二条　违反本条例第三十一条第一项，供水单位供水水质不符合国家生活饮用水卫生标准的，由城镇供水主管部门责令限期改正、采取应急供水措施，处2万元以上20万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def fine_ff8081819ff54a6401a040cf87607d84 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a040cf87607d84 (fen : Nat) :
    fine_ff8081819ff54a6401a040cf87607d84 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040cf87607d84 1999999, fine_ff8081819ff54a6401a040cf87607d84 2000000, fine_ff8081819ff54a6401a040cf87607d84 20000000, fine_ff8081819ff54a6401a040cf87607d84 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文
第九十条　违反本条例第七十一条第四款规定，有关排污单位拒不执行重污染天气停产、限产或者错峰生产应急措施决定的，由生态环境主管部门责令改正，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081819ff54a6401a040cff0e77d93 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a040cff0e77d93 (fen : Nat) :
    fine_ff8081819ff54a6401a040cff0e77d93 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040cff0e77d93 1999999, fine_ff8081819ff54a6401a040cff0e77d93 2000000, fine_ff8081819ff54a6401a040cff0e77d93 10000000, fine_ff8081819ff54a6401a040cff0e77d93 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文
第四十三条　违反本条例第二十三条规定的，依法赔偿损失；由林业主管部门、农业农村主管部门按照职责分工责令停止违法行为，按照以下规定予以处罚：
（一）违反第一项、第二项、第七项至第九项规定造成林木毁坏的，补种毁坏林木株数一倍以上三倍以下的树木，可以处毁坏林木价值二倍以上五倍以下罚款；造成林地毁坏的，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下罚款；
（二）违反第三项至第五项规定的，限期拆除、恢复植被和林业生产条件，补种毁坏林木株数十倍的树木，并处恢复植被和林业生产条件所需费用三倍以下罚款；
（三）违反第六项规定的，补种采伐林木株数一倍以上五倍以下的树木，并处采伐林木价值五倍以上十倍以下罚款；
（四）违反第十项规定，使用者为单位的，处5万元以上10万元以下罚款；使用者为个人的，处500元以上2千元以下罚款，情节严重的，处2千元以上1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081819ff541ea01a040db841f5289 := inBand 5000000 10000000
theorem rule_ff8081819ff541ea01a040db841f5289 (fen : Nat) :
    fine_ff8081819ff541ea01a040db841f5289 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040db841f5289 4999999, fine_ff8081819ff541ea01a040db841f5289 5000000, fine_ff8081819ff541ea01a040db841f5289 10000000, fine_ff8081819ff541ea01a040db841f5289 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文
第三十五条　危险化学品输送管道的建设应当符合相关规划，避开城市地下管网等各类地下空间和设施以及人员聚居、聚集区。
危险化学品输送管道运营单位应当自管道竣工验收合格之日起六十日内，将竣工测量图报县级以上人民政府管道主管部门和当地自然资源主管部门备案。
危险化学品输送管道运营单位应当对危险化学品输送管道及其附属设施设置明显标志，配备专人进行日常巡护。安全风险较大的区域和场所，应当进行重点监测监控。对于占压管道、不符合管道保护安全距离等无法自行排除的事故隐患，应当及时向有关部门报告。
施工作业涉及危险化学品输送管道安全的，施工单位应当及时将施工方案报送管道运营单位，并与管道运营单位共同制定应急预案，采取安全防护措施；管道运营单位应当指派专人到现场进行指导。
期限余量 · 「自管道竣工验收合格之日起六十日内」
-/
def left_ff8081819ff541ea01a040cf1be0516e := remaining .day 60
theorem rule_ff8081819ff541ea01a040cf1be0516e (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a040cf1be0516e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff541ea01a040cf1be0516e .day 59, left_ff8081819ff541ea01a040cf1be0516e .day 60, left_ff8081819ff541ea01a040cf1be0516e .day 61, left_ff8081819ff541ea01a040cf1be0516e .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文
第十五条　宗教院校聘用外籍专业人员，应当征得省宗教团体同意后，向省宗教事务部门提出申请。
省宗教事务部门应当自收到申请材料之日起20日内提出审核意见，报国家宗教事务部门审批。经国家宗教事务部门同意后，宗教院校到所在地外国人工作管理部门办理相关手续。
期限余量 · 「自收到申请材料之日起20日内」
-/
def left_ff8080816f21a161016f36af1032636f := remaining .day 20
theorem rule_ff8080816f21a161016f36af1032636f (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f36af1032636f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816f21a161016f36af1032636f .day 19, left_ff8080816f21a161016f36af1032636f .day 20, left_ff8080816f21a161016f36af1032636f .day 21, left_ff8080816f21a161016f36af1032636f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文
第十条　产品质量监督检查的检验结果应当告知被检查者。被检查者对检验结果有异议的，可以自收到检验结果之日起15日内向实施监督检查的市场监督管理部门或者其上级市场监督管理部门申请复检，由受理复检的市场监督管理部门作出复检结论。
期限余量 · 「自收到检验结果之日起15日内」
-/
def left_ff808181844232f70185528b41a42660 := remaining .day 15
theorem rule_ff808181844232f70185528b41a42660 (used : Nat) :
    (∃ r : Int, left_ff808181844232f70185528b41a42660 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844232f70185528b41a42660 .day 14, left_ff808181844232f70185528b41a42660 .day 15, left_ff808181844232f70185528b41a42660 .day 16, left_ff808181844232f70185528b41a42660 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文
第二十四条　在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由相关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016cc1cc4f181194 := inBand 2000000 10000000
theorem rule_2c90e5b96c128b4c016cc1cc4f181194 (fen : Nat) :
    fine_2c90e5b96c128b4c016cc1cc4f181194 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cc1cc4f181194 1999999, fine_2c90e5b96c128b4c016cc1cc4f181194 2000000, fine_2c90e5b96c128b4c016cc1cc4f181194 10000000, fine_2c90e5b96c128b4c016cc1cc4f181194 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文
第七条　农民专业合作社应当向市场监督管理部门提交相应资料，申请设立登记。登记机关应当自受理登记申请之日起二十日内办理完毕，向符合登记条件的申请者颁发营业执照，登记类型为农民专业合作社。
登记机关应当将农民专业合作社的登记信息与同级农业农村（经管）部门共享。
期限余量 · 「自受理登记申请之日起二十日内」
-/
def left_ff808181927f0e7b019487ad848b5aaa := remaining .day 20
theorem rule_ff808181927f0e7b019487ad848b5aaa (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019487ad848b5aaa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b019487ad848b5aaa .day 19, left_ff808181927f0e7b019487ad848b5aaa .day 20, left_ff808181927f0e7b019487ad848b5aaa .day 21, left_ff808181927f0e7b019487ad848b5aaa .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文
第二十六条　台湾事务办事机构转交有关机关或者部门处理的投诉事项，承办单位应当在三十日内办结，并将办理结果告知投诉人和台湾事务办事机构。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016128060c5b47ba := remaining .day 30
theorem rule_4028abcc61277793016128060c5b47ba (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128060c5b47ba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128060c5b47ba .day 29, left_4028abcc61277793016128060c5b47ba .day 30, left_4028abcc61277793016128060c5b47ba .day 31, left_4028abcc61277793016128060c5b47ba .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文
第十八条　决算草案经本级常务委员会审查和批准后，人民政府财政部门应当自批准之日起二十日内向本级各部门批复决算、向下级人民政府财政部门下达资金结算。
决算草案未能获得常务委员会批准的，人民政府应当根据常务委员会的审议意见依法重新编制决算草案，并在六十日内提请本级常务委员会审查和批准。
期限余量 · 「自批准之日起二十日内」
-/
def left_4028abcc61277793016128692a9927cc := remaining .day 20
theorem rule_4028abcc61277793016128692a9927cc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128692a9927cc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128692a9927cc .day 19, left_4028abcc61277793016128692a9927cc .day 20, left_4028abcc61277793016128692a9927cc .day 21, left_4028abcc61277793016128692a9927cc .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文
第五十七条　相关部门、企业事业单位阻挠公民履行征召、担负国防勤务义务或者拒绝、拖延执行专业保障任务的，由县级以上人民政府责令限期改正；逾期不改的，强制其履行义务，并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612810ae2e5114 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612810ae2e5114 (fen : Nat) :
    fine_4028abcc6127779301612810ae2e5114 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612810ae2e5114 999999, fine_4028abcc6127779301612810ae2e5114 1000000, fine_4028abcc6127779301612810ae2e5114 5000000, fine_4028abcc6127779301612810ae2e5114 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文
第十五条　设立房地产开发企业，应当按《房地产管理法》规定办理注册登记。
房地产开发企业在领取营业执照后的三十日内，应当到登记机关所在地的县级以上人民政府建设行政主管部门申报确定资质等级和业务范围。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612865e0d524b6 := remaining .day 30
theorem rule_4028abcc6127779301612865e0d524b6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612865e0d524b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612865e0d524b6 .day 29, left_4028abcc6127779301612865e0d524b6 .day 30, left_4028abcc6127779301612865e0d524b6 .day 31, left_4028abcc6127779301612865e0d524b6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文
第五十四条　妇女合法权益受到侵害的，可以向妇女联合会等妇女组织求助。妇女联合会等妇女组织应当维护被侵害妇女的合法权益，有权要求并协助有关部门或者单位查处。
有关部门或者单位应当依法查处，并予以答复；不予处理或者处理不当的，县级以上人民政府负责妇女儿童工作的机构、妇女联合会可以向其发出督促处理意见，必要时可以提请同级人民政府开展督查。有关部门或者单位应当自接到督促处理意见之日起三十日内依法处理并作出答复。逾期不处理也不答复的，县级以上人民政府负责妇女儿童工作的机构、妇女联合会可以建议有权机关责令其改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
受害妇女进行诉讼需要帮助的，妇女联合会应当给予支持和帮助。
期限余量 · 「自接到督促处理意见之日起三十日内」
-/
def left_ff808181999a5c1a0199cc18c589486d := remaining .day 30
theorem rule_ff808181999a5c1a0199cc18c589486d (used : Nat) :
    (∃ r : Int, left_ff808181999a5c1a0199cc18c589486d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181999a5c1a0199cc18c589486d .day 29, left_ff808181999a5c1a0199cc18c589486d .day 30, left_ff808181999a5c1a0199cc18c589486d .day 31, left_ff808181999a5c1a0199cc18c589486d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文
第四十条　工会对违反法律法规规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理；人民政府或者有关部门应当自接到工会申请之日起三十日内作出处理，或者给予答复。工会也可以依法向人民法院提起诉讼。
期限余量 · 「自接到工会申请之日起三十日内」
-/
def left_ff8081818c24df58018c5d2b016632a8 := remaining .day 30
theorem rule_ff8081818c24df58018c5d2b016632a8 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c5d2b016632a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018c5d2b016632a8 .day 29, left_ff8081818c24df58018c5d2b016632a8 .day 30, left_ff8081818c24df58018c5d2b016632a8 .day 31, left_ff8081818c24df58018c5d2b016632a8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文
第二十条　行政主管部门依法对广告内容进行发布前审查，应自受理之日起七日内作出审查决定。法律、法规另有规定的，从其规定。
经行政主管部门审定的广告内容，广告发布者不得修改；发现有错误的，应要求行政主管部门重新审查。
期限余量 · 「自受理之日起七日内」
-/
def left_ff8081817b8269ff017b86e9dcef0dee := remaining .day 7
theorem rule_ff8081817b8269ff017b86e9dcef0dee (used : Nat) :
    (∃ r : Int, left_ff8081817b8269ff017b86e9dcef0dee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817b8269ff017b86e9dcef0dee .day 6, left_ff8081817b8269ff017b86e9dcef0dee .day 7, left_ff8081817b8269ff017b86e9dcef0dee .day 8, left_ff8081817b8269ff017b86e9dcef0dee .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文
第三十六条　归侨、侨眷在其合法权益受到侵害时，有权要求侨务行政主管部门或者其他有关部门依法处理，受理部门应当在接到书面要求之日起30日内处理，并将处理结果告知申请人；归侨、侨眷也可以依法向人民法院提起诉讼。
期限余量 · 「30日内」
-/
def left_ff80808172b5fee801730f2c6b77283d := remaining .day 30
theorem rule_ff80808172b5fee801730f2c6b77283d (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee801730f2c6b77283d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808172b5fee801730f2c6b77283d .day 29, left_ff80808172b5fee801730f2c6b77283d .day 30, left_ff80808172b5fee801730f2c6b77283d .day 31, left_ff80808172b5fee801730f2c6b77283d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文
第三十五条　教师认为学校或者其他教育机构侵犯其合法权益的，或者对学校或者其他教育机构作出的处理不服的，可以向教育行政部门提出申诉，教育行政部门应当在接到申诉后三十日内作出处理。
教师认为当地人民政府有关行政部门侵犯其根据本办法规定享有的权利的，可以向同级人民政府或者上一级人民政府有关部门提出申诉，同级人民政府或者上一级人民政府有关部门应当认真核实，尽快作出处理。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612864db7a23c6 := remaining .day 30
theorem rule_4028abcc6127779301612864db7a23c6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612864db7a23c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612864db7a23c6 .day 29, left_4028abcc6127779301612864db7a23c6 .day 30, left_4028abcc6127779301612864db7a23c6 .day 31, left_4028abcc6127779301612864db7a23c6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文
第三十条　违反本办法第十五条，在工程建设、生产活动以及房屋拆迁过程中发现文物或者可能属于文物，在文物行政部门通知停工后仍强行施工、生产，或者在考古发掘结束前擅自恢复施工、生产的，由文物行政部门予以制止，责令采取补救措施；尚未造成严重后果的，由县级以上文物行政部门处以5千元以上5万元以下罚款；造成严重后果的，处以5万元以上50万元以下罚款。
海关、公安、工商行政部门依法没收的文物，逾期不按规定移交的，由同级人民政府责令其限期移交，并可对负有责任的主管人员和其他直接责任人员给予行政处分。
文物行政部门以及公安、工商行政、海关、建设规划等部门，违反本办法玩忽职守、滥用职权、徇私舞弊，造成珍贵文物损毁或者流失的，对负有责任的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def fine_ff8080816ea719d7016eb133239e5c8f := inBand 5000000 50000000
theorem rule_ff8080816ea719d7016eb133239e5c8f (fen : Nat) :
    fine_ff8080816ea719d7016eb133239e5c8f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8080816ea719d7016eb133239e5c8f 4999999, fine_ff8080816ea719d7016eb133239e5c8f 5000000, fine_ff8080816ea719d7016eb133239e5c8f 50000000, fine_ff8080816ea719d7016eb133239e5c8f 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文
第五十条　违反本办法第三十三条第一款规定，向未成年人出售烟酒的，由负责烟草、酒类专卖的主管部门责令改正，并可处100元以上500元以下罚款；拒不改正的，处500元以上2000元以下的罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_4028abcc612777930161280d58764dcd := inBand 10000 50000
theorem rule_4028abcc612777930161280d58764dcd (fen : Nat) :
    fine_4028abcc612777930161280d58764dcd fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161280d58764dcd 9999, fine_4028abcc612777930161280d58764dcd 10000, fine_4028abcc612777930161280d58764dcd 50000, fine_4028abcc612777930161280d58764dcd 50001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文
第二十二条　村民委员会应当在便于村民观看的地方设立固定的村务公开栏，并可以利用广播、电视、网络或者发送手机短信、印发公开信等多种形式公开村务。
村民对公布的村务内容有疑问的，可以直接向村民委员会询问或者提出意见，也可以通过村务监督委员会要求村民委员会作出解答，村民委员会应当在十日内作出答复。
期限余量 · 「十日内」
-/
def left_ff8080816facb59c016fb271854f0a56 := remaining .day 10
theorem rule_ff8080816facb59c016fb271854f0a56 (used : Nat) :
    (∃ r : Int, left_ff8080816facb59c016fb271854f0a56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816facb59c016fb271854f0a56 .day 9, left_ff8080816facb59c016fb271854f0a56 .day 10, left_ff8080816facb59c016fb271854f0a56 .day 11, left_ff8080816facb59c016fb271854f0a56 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文
第三十三条　拒报、谎报、隐瞒、伪造以及涂改孕产妇死亡、婴儿死亡及新生儿出生缺陷报告的，由县以上卫生健康主管部门责令其改正；并根据情节轻重，给予直接责任人处以100元以上500元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def fine_ff8081818160c35a0181610f0d90021b := inBand 10000 50000
theorem rule_ff8081818160c35a0181610f0d90021b (fen : Nat) :
    fine_ff8081818160c35a0181610f0d90021b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818160c35a0181610f0d90021b 9999, fine_ff8081818160c35a0181610f0d90021b 10000, fine_ff8081818160c35a0181610f0d90021b 50000, fine_ff8081818160c35a0181610f0d90021b 50001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文
第二十三条　违反本办法下列条款规定的，由县级以上气象主管机构处罚；构成犯罪的，依法追究刑事责任：
（一）违反第九条、第十二条规定的，责令改正，给予警告，可以并处1千元以上1万元以下的罚款；造成严重后果的，处以1万元以上5万元以下罚款；
（二）违反第十六条第二款、第三款规定的，责令改正，给予警告，可以并处1万元以上10万元以下罚款，造成损失的，依法承担赔偿责任；
（三）违反第二十条第二款规定的，责令改正，给予警告，可以并处1千元以上5万元以下罚款；
（四）违反第二十一条规定，升放无人驾驶自由气球、系留气球活动不符合气象主管机构制定的技术规范的，责令改正，给予警告，可以处1万元以下罚款；情节严重的，处1万元以上3万元以下罚款；造成重大事故或者严重后果的，依照《中华人民共和国安全生产法》有关规定处罚。作业单位未取得资质证书从事升放气球活动的，责令停止违法行为，处1万元以上3万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff808181842c261c0185528c1c0d643f := inBand 1000000 10000000
theorem rule_ff808181842c261c0185528c1c0d643f (fen : Nat) :
    fine_ff808181842c261c0185528c1c0d643f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181842c261c0185528c1c0d643f 999999, fine_ff808181842c261c0185528c1c0d643f 1000000, fine_ff808181842c261c0185528c1c0d643f 10000000, fine_ff808181842c261c0185528c1c0d643f 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文
第二十六条　违反本办法规定，擅自占用、损坏水土保持设施的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对个人处1千元以上1万元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081819ff54a6401a040da5c257e67 := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a040da5c257e67 (fen : Nat) :
    fine_ff8081819ff54a6401a040da5c257e67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040da5c257e67 999999, fine_ff8081819ff54a6401a040da5c257e67 1000000, fine_ff8081819ff54a6401a040da5c257e67 5000000, fine_ff8081819ff54a6401a040da5c257e67 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文
第四十一条　违反本办法第二十四条第三款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def fine_ff8081819ff54a6401a040da15777e5e := inBand 5000000 50000000
theorem rule_ff8081819ff54a6401a040da15777e5e (fen : Nat) :
    fine_ff8081819ff54a6401a040da15777e5e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040da15777e5e 4999999, fine_ff8081819ff54a6401a040da15777e5e 5000000, fine_ff8081819ff54a6401a040da15777e5e 50000000, fine_ff8081819ff54a6401a040da15777e5e 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文
第十三条　在天然捕捞水域从事水生动植物捕捞的单位或者个人，应当向其所在地的县级以上渔业行政主管部门申请领取捕捞许可证。跨行政区域捕捞作业的，必须持捕捞许可证到捕捞作业地的县级以上渔业行政主管部门办理捕捞签证手续。
渔业行政主管部门在收到申办捕捞许可证之日起10日内予以审核，对符合《渔业法》规定条件的，应当及时办理。对持有捕捞许可证跨行政区域捕捞作业的，捕捞作业地的渔业行政主管部门应当依照规定及时办理捕捞签证手续。
期限余量 · 「10日内」
-/
def left_4028abcc612777930161286a8133290d := remaining .day 10
theorem rule_4028abcc612777930161286a8133290d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286a8133290d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161286a8133290d .day 9, left_4028abcc612777930161286a8133290d .day 10, left_4028abcc612777930161286a8133290d .day 11, left_4028abcc612777930161286a8133290d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文
第三十三条　违反本办法第十七条第二款规定，经营者向未成年人售烟或者未在显著位置设置不向未成年人售烟标志的，由烟草专卖行政主管部门责令限期改正，给予警告，没收违法所得，可以并处2千元以上5万元以下的罚款；拒不改正或者情节严重的，责令暂停烟草专卖零售业务、进行停业整顿或者吊销烟草专卖零售许可证，可以并处5万元以上50万元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def fine_ff8081818bd266a3018bd5d8ae811226 := inBand 5000000 50000000
theorem rule_ff8081818bd266a3018bd5d8ae811226 (fen : Nat) :
    fine_ff8081818bd266a3018bd5d8ae811226 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081818bd266a3018bd5d8ae811226 4999999, fine_ff8081818bd266a3018bd5d8ae811226 5000000, fine_ff8081818bd266a3018bd5d8ae811226 50000000, fine_ff8081818bd266a3018bd5d8ae811226 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文
第二十一条　临床用血的包装、储存、运输，不符合国家规定的卫生标准和要求的，由县以上卫生行政部门责令限期改正，给予警告，并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127f9d00d3a92 := inBand 100000 1000000
theorem rule_4028abcc61277793016127f9d00d3a92 (fen : Nat) :
    fine_4028abcc61277793016127f9d00d3a92 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f9d00d3a92 99999, fine_4028abcc61277793016127f9d00d3a92 100000, fine_4028abcc61277793016127f9d00d3a92 1000000, fine_4028abcc61277793016127f9d00d3a92 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文
第三十一条　矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产的，由安全生产监督管理部门会同矿山企业主管部门责令其停止生产，并由安全生产监督管理部门处以2000元以上50000元以下的罚款；拒不停止生产的，由安全生产监督管理部门提请县级以上人民政府决定后，由地质矿产主管部门吊销采矿许可证，工商行政管理部门吊销营业执照。
罚款区间 · 「2000元以上50000元以下的罚款」
-/
def fine_4028abcc612777930161285f68041e97 := inBand 200000 5000000
theorem rule_4028abcc612777930161285f68041e97 (fen : Nat) :
    fine_4028abcc612777930161285f68041e97 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285f68041e97 199999, fine_4028abcc612777930161285f68041e97 200000, fine_4028abcc612777930161285f68041e97 5000000, fine_4028abcc612777930161285f68041e97 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文
第四十六条　养老服务机构和其他社会组织有下列行为之一的，由相关部门责令限期改正；拒不改正或者情节严重的，处1万元以上3万元以下罚款；侵害老年人人身、财产权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）未与老年人或者其代理人签订服务协议，或者协议严重损害老年人合法权益的；
（二）擅自暂停或者终止服务的；
（三）提供虚假材料、隐瞒真实情况或者拒绝提供反映其活动情况真实材料的；
（四）擅自改变养老服务机构性质或者利用养老服务机构的房屋、场地、设施从事与养老服务无关活动的；
（五）其他未按照国家有关标准和规定开展服务的。
采取虚报、隐瞒、伪造等手段，骗取补助、补贴和其他优惠待遇的，由相关部门责令退回已获取的补助资金或者社会养老服务补贴，处非法所得一倍以上三倍以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081818160c1520181612070f502b9 := inBand 1000000 3000000
theorem rule_ff8081818160c1520181612070f502b9 (fen : Nat) :
    fine_ff8081818160c1520181612070f502b9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818160c1520181612070f502b9 999999, fine_ff8081818160c1520181612070f502b9 1000000, fine_ff8081818160c1520181612070f502b9 3000000, fine_ff8081818160c1520181612070f502b9 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文
第十四条　审查单位应当自收到节能评估报告之日起15日内出具节能审查文件。未经节能审查评估或者经审查未通过的固定资产投资项目，建设单位不得开工建设;政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
期限余量 · 「自收到节能评估报告之日起15日内」
-/
def left_ff8080816ea719d7016eb1034b16579c := remaining .day 15
theorem rule_ff8080816ea719d7016eb1034b16579c (used : Nat) :
    (∃ r : Int, left_ff8080816ea719d7016eb1034b16579c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816ea719d7016eb1034b16579c .day 14, left_ff8080816ea719d7016eb1034b16579c .day 15, left_ff8080816ea719d7016eb1034b16579c .day 16, left_ff8080816ea719d7016eb1034b16579c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文
第七十八条　对道路交通违法行为人处以警告、200元以下罚款，交通警察可以当场作出行政处罚决定，并出具行政处罚决定书。
当事人应当自收到罚款的行政处罚决定书之日起15日内，到指定的银行缴纳罚款。但在边远、交通不便地区，在夜间或者在高速公路上对过境的机动车驾驶人处以200元以下罚款，机动车驾驶人到指定的银行缴纳罚款确有困难的，经当事人提出，交通警察可以当场收缴罚款，并同时开具省财政部门统一制发的罚款收据。
对行人、乘车人和非机动车驾驶人的罚款，当事人无异议的，可以当场予以收缴并开具省财政部门统一制发的罚款收据。
期限余量 · 「自收到罚款的行政处罚决定书之日起15日内」
-/
def left_ff8080816ea719d7016eb0e71832540d := remaining .day 15
theorem rule_ff8080816ea719d7016eb0e71832540d (used : Nat) :
    (∃ r : Int, left_ff8080816ea719d7016eb0e71832540d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816ea719d7016eb0e71832540d .day 14, left_ff8080816ea719d7016eb0e71832540d .day 15, left_ff8080816ea719d7016eb0e71832540d .day 16, left_ff8080816ea719d7016eb0e71832540d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文
第二十九条　违反本办法，法律、行政法规有规定的，从其规定。有下列行为的，按以下规定处理：
（一）违反本办法第十五条规定，污染、破坏自然保护区或者野生动物生息繁衍场所的，由野生动物行政主管部门责令其停止破坏行为，限期恢复原状，不能恢复原状的，按照相当于恢复原状所需费用的三倍以下的标准处以罚款；构成犯罪的，依法追究刑事责任。
（二）伪造、变造、买卖、转让、租借有关证件、专用标识或者有关批准文件的，由野生动物行政主管部门没收违法证件、专用标识、有关批准文件和违法所得，并处五万元以上二十五万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
缴获、没收的野生动物或其产品，由野生动物行政主管部门按规定处理。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def fine_ff8080816ea719d7016eb09471dc48c4 := inBand 5000000 25000000
theorem rule_ff8080816ea719d7016eb09471dc48c4 (fen : Nat) :
    fine_ff8080816ea719d7016eb09471dc48c4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (fine_ff8080816ea719d7016eb09471dc48c4 4999999, fine_ff8080816ea719d7016eb09471dc48c4 5000000, fine_ff8080816ea719d7016eb09471dc48c4 25000000, fine_ff8080816ea719d7016eb09471dc48c4 25000001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文
第三十四条　违反本办法第二十一条规定，擅自发布水文情报预报或者汛情公告的，由县级以上水行政主管部门责令停止违法行为，对单位可以处1千元以上5千元以下的罚款，对个人可以处100元以上500元以下的罚款。
罚款区间 · 「100元以上500元以下的罚款」
-/
def fine_ff808081777d0c940177c9d00cc34a1b := inBand 10000 50000
theorem rule_ff808081777d0c940177c9d00cc34a1b (fen : Nat) :
    fine_ff808081777d0c940177c9d00cc34a1b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081777d0c940177c9d00cc34a1b 9999, fine_ff808081777d0c940177c9d00cc34a1b 10000, fine_ff808081777d0c940177c9d00cc34a1b 50000, fine_ff808081777d0c940177c9d00cc34a1b 50001) =
    (false, true, true, false) := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文
第十一条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向作出不许可决定的主管机关的同级人民政府申请复议；人民政府应当自接到复议申请书之日起三日内作出决定，并将复议决定书面通知申请复议人和同级主管机关。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc612777930161286147e02062 := remaining .day 3
theorem rule_4028abcc612777930161286147e02062 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286147e02062 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161286147e02062 .day 2, left_4028abcc612777930161286147e02062 .day 3, left_4028abcc612777930161286147e02062 .day 4, left_4028abcc612777930161286147e02062 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文
第三十一条　申请实验动物生产、使用许可证的单位和个人应当向省科学技术行政部门提交申请材料。省科学技术行政部门应当组织专家评审、进行现场检查核验。对达到等级标准的，省科学技术行政部门应当自受理行政许可申请之日起二十日内作出行政许可决定；对未达到等级标准的，提出整改意见。
期限余量 · 「自受理行政许可申请之日起二十日内」
-/
def left_ff8081818160c15201816122854802d6 := remaining .day 20
theorem rule_ff8081818160c15201816122854802d6 (used : Nat) :
    (∃ r : Int, left_ff8081818160c15201816122854802d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818160c15201816122854802d6 .day 19, left_ff8081818160c15201816122854802d6 .day 20, left_ff8081818160c15201816122854802d6 .day 21, left_ff8081818160c15201816122854802d6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文
第三十九条　用人单位招用劳动者、终止或者解除与劳动者的劳动关系，应当到当地公共就业服务机构为劳动者办理登记手续。用人单位招用人员后，应当自招用之日起三十日内办理登记手续；用人单位终止或者解除与劳动者的劳动关系后，应当自终止或者解除劳动关系之日起十五日内办理登记手续。
劳动者从事个体经营或者灵活就业的，由本人在乡镇、街道、社区公共就业服务机构办理就业登记手续。
期限余量 · 「自招用之日起三十日内」
-/
def left_ff80808172b5fee801730f13063127e4 := remaining .day 30
theorem rule_ff80808172b5fee801730f13063127e4 (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee801730f13063127e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808172b5fee801730f13063127e4 .day 29, left_ff80808172b5fee801730f13063127e4 .day 30, left_ff80808172b5fee801730f13063127e4 .day 31, left_ff80808172b5fee801730f13063127e4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文
第三十九条　居民委员会应当自新一届居民委员会产生之日起十日内完成公章、办公设施、财务账目、资料档案、资产资金等的移交工作。移交的项目、数量、重要情况等应当详细记录并存档。工作移交由居民选举委员会主持，由街道办事处监督。
期限余量 · 「自新一届居民委员会产生之日起十日内」
-/
def left_ff8081819ff541ea01a03295694b1087 := remaining .day 10
theorem rule_ff8081819ff541ea01a03295694b1087 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a03295694b1087 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a03295694b1087 .day 9, left_ff8081819ff541ea01a03295694b1087 .day 10, left_ff8081819ff541ea01a03295694b1087 .day 11, left_ff8081819ff541ea01a03295694b1087 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第二十条　工会劳动法律监督委员会发现用人单位存在违反劳动法律法规、侵害职工合法权益行为或者收到有关投诉、举报的，应当进行登记。对属于工会劳动法律监督范围的，向同级工会报告，并及时进行调查、反馈。对不属于工会劳动法律监督范围或者已经由行政机关、仲裁机构、人民法院受理的投诉、举报事项，自收到投诉、举报之日起五日内告知实名投诉人、举报人。
期限余量 · 「自收到投诉、举报之日起五日内」
-/
def left_ff808181927f127601929eb253566568 := remaining .day 5
theorem rule_ff808181927f127601929eb253566568 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601929eb253566568 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f127601929eb253566568 .day 4, left_ff808181927f127601929eb253566568 .day 5, left_ff808181927f127601929eb253566568 .day 6, left_ff808181927f127601929eb253566568 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第四十六条　违反本条例规定，制作、播放含有禁止内容的节目的，由县级以上人民政府广播电视行政部门责令改正，没收违法所得和节目载体，并处3万元以上5万元以下罚款；情节严重的，依法吊销许可证。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def fine_2c90e5ba6200715a016486b0d90501e2 := inBand 3000000 5000000
theorem rule_2c90e5ba6200715a016486b0d90501e2 (fen : Nat) :
    fine_2c90e5ba6200715a016486b0d90501e2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_2c90e5ba6200715a016486b0d90501e2 2999999, fine_2c90e5ba6200715a016486b0d90501e2 3000000, fine_2c90e5ba6200715a016486b0d90501e2 5000000, fine_2c90e5ba6200715a016486b0d90501e2 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第四十五条　工程竣工后，建设单位应当组织工程勘察、设计、施工、监理等有关单位进行竣工验收。工程经验收合格，方可交付使用。验收不合格的，施工单位应当负责返修。
建设单位应当自建设工程竣工验收合格之日起15日内，向建设行政主管部门或者其他有关部门备案。
施工单位应当向建设单位提供已竣工验收工程完整的工程技术档案、竣工图，并提供工程保修书以及有关工程使用、保养、维护的说明。建设单位应当在工程竣工验收三个月内向当地城建档案管理机构移交建设项目档案。
期限余量 · 「自建设工程竣工验收合格之日起15日内」
-/
def left_ff8081817b8269ff017b86eed61f0e39 := remaining .day 15
theorem rule_ff8081817b8269ff017b86eed61f0e39 (used : Nat) :
    (∃ r : Int, left_ff8081817b8269ff017b86eed61f0e39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817b8269ff017b86eed61f0e39 .day 14, left_ff8081817b8269ff017b86eed61f0e39 .day 15, left_ff8081817b8269ff017b86eed61f0e39 .day 16, left_ff8081817b8269ff017b86eed61f0e39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第二十九条　任何单位和个人不得在体格检查、政治考核中弄虚作假，不得为公民参军入伍或者逃避服兵役义务提供虚假证明。
应征公民对体格检查、政治考核结果有异议的，可以自收到结果之日起五个工作日内，向县级以上人民政府征兵办公室提出书面复查申请。征兵办公室按照国家和省有关规定及时办理。
期限余量 · 「自收到结果之日起五个工作日内」
-/
def left_ff8081819cf9f588019d84b9c457106d := remaining .workday 5
theorem rule_ff8081819cf9f588019d84b9c457106d (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d84b9c457106d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819cf9f588019d84b9c457106d .workday 4, left_ff8081819cf9f588019d84b9c457106d .workday 5, left_ff8081819cf9f588019d84b9c457106d .workday 6, left_ff8081819cf9f588019d84b9c457106d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文
第十三条　慈善组织开展公开募捐，应当依法制定募捐方案，并提前十日报其登记的民政部门备案。涉及公共安全、公共秩序、消防等事项的，还应当按照有关法律、法规的规定办理相关手续。
为应对重大自然灾害、事故灾难和公共卫生事件等突发事件，无法在开展公开募捐活动前办理募捐方案备案的，应当在公开募捐活动开始后十日内补办备案手续。
期限余量 · 「十日内」
-/
def left_ff8081817a389105017a64c0d4f9329d := remaining .day 10
theorem rule_ff8081817a389105017a64c0d4f9329d (used : Nat) :
    (∃ r : Int, left_ff8081817a389105017a64c0d4f9329d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817a389105017a64c0d4f9329d .day 9, left_ff8081817a389105017a64c0d4f9329d .day 10, left_ff8081817a389105017a64c0d4f9329d .day 11, left_ff8081817a389105017a64c0d4f9329d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文
第五十五条　旅游经营者在旅游经营活动中违反本条例，有下列行为之一的，按照以下规定予以处罚：（一）未取得等级而擅自使用等级标识、称谓的，由旅游主管部门责令改正，处1万元以上3万元以下罚款；逾期不改正的，由有关部门责令停业整顿。已取得相应等级，但使用等级标识、称谓不实的，由旅游主管部门责令改正，处2千元以上1万元以下罚款；逾期不改正的，降低或者取消所评定的等级；（二）使用不符合规定的车辆、船舶承担旅游运输的，由旅游主管部门责令改正，没收违法所得，处1万元以上5万元以下罚款；逾期不改正的，吊销业务经营许可证。旅游客运车辆、船舶超过核定载客人数的，由公安机关交通管理部门或者海事管理机构依法予以处罚；（三）强制、纠缠、诱骗或者胁迫旅游者购买商品、接受服务的，由旅游主管部门或者市场监督管理部门处2千元以上1万元以下罚款；情节严重的，处5千元以上2万元以下罚款。旅行社及导游有前款第三项行为的，依照有关法律、行政法规处罚。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a040d40b077de5 := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a040d40b077de5 (fen : Nat) :
    fine_ff8081819ff54a6401a040d40b077de5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040d40b077de5 999999, fine_ff8081819ff54a6401a040d40b077de5 1000000, fine_ff8081819ff54a6401a040d40b077de5 3000000, fine_ff8081819ff54a6401a040d40b077de5 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文
第二十条　无线电台执照有效期届满或者因其他原因终止使用无线电台（站）的，应当立即停止使用无线电台（站），及时办理注销手续，交回无线电台执照，并自无线电台执照注销之日起60个工作日内拆除无线电台（站）及天线等附属设备。未办理注销手续的，省无线电管理机构可以依法注销其核发的无线电台执照。
无线电台执照被依法撤销、吊销的，应当立即停止使用无线电台（站），拆除无线电台（站）及天线等附属设备，交回无线电台执照。
期限余量 · 「自无线电台执照注销之日起60个工作日内」
-/
def left_ff8081819ff54ab801a11ea4c458199a := remaining .workday 60
theorem rule_ff8081819ff54ab801a11ea4c458199a (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a11ea4c458199a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff8081819ff54ab801a11ea4c458199a .workday 59, left_ff8081819ff54ab801a11ea4c458199a .workday 60, left_ff8081819ff54ab801a11ea4c458199a .workday 61, left_ff8081819ff54ab801a11ea4c458199a .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第三十五条　村民委员会应当自新一届村民委员会产生之日起十日内完成公章、办公设施、财务账目、资料档案、集体资产等的移交工作。移交的项目、数量、重要情况等应当详细记录并存档。工作移交由村民选举委员会主持，由乡镇人民政府监督。
期限余量 · 「自新一届村民委员会产生之日起十日内」
-/
def left_ff8081819ff54a6401a03292cb22257d := remaining .day 10
theorem rule_ff8081819ff54a6401a03292cb22257d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a03292cb22257d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54a6401a03292cb22257d .day 9, left_ff8081819ff54a6401a03292cb22257d .day 10, left_ff8081819ff54a6401a03292cb22257d .day 11, left_ff8081819ff54a6401a03292cb22257d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文
第四十二条　违反本条例第十九条第四款，承运人未按照规定承运或者收寄的，由林业有害生物防治检疫机构给予警告，责令改正，没收违法所得，并处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc612777930161280dbc7d4e2d := inBand 1000000 5000000
theorem rule_4028abcc612777930161280dbc7d4e2d (fen : Nat) :
    fine_4028abcc612777930161280dbc7d4e2d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161280dbc7d4e2d 999999, fine_4028abcc612777930161280dbc7d4e2d 1000000, fine_4028abcc612777930161280dbc7d4e2d 5000000, fine_4028abcc612777930161280dbc7d4e2d 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文
第三十二条　单位和个人持有身份证件、介绍信等合法证明，可以利用档案馆已开放的档案。利用档案馆未开放的档案以及有关机关、团体、企业事业单位和其他组织保管尚未移交的档案，按照国家有关规定办理。
档案馆不按照规定开放利用的，单位和个人可以向档案主管部门投诉。接到投诉的档案主管部门应当及时调查处理，并在接到投诉之日起三十日内将处理结果告知投诉人。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b0192ac95d9d35880 := remaining .day 30
theorem rule_ff808181927f0e7b0192ac95d9d35880 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192ac95d9d35880 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0192ac95d9d35880 .day 29, left_ff808181927f0e7b0192ac95d9d35880 .day 30, left_ff808181927f0e7b0192ac95d9d35880 .day 31, left_ff808181927f0e7b0192ac95d9d35880 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文
第二十九条　流入方未履行森林防火责任的，由县级以上人民政府林业主管部门、应急管理部门按照职责分工责令改正，对单位处2万元以上10万元以下罚款，对个人处1千元以上1万元以下罚款；拒不改正的，对单位处5万元以上20万元以下罚款，对个人处2千元以上2万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081819ff541ea01a040d9c7345264 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a040d9c7345264 (fen : Nat) :
    fine_ff8081819ff541ea01a040d9c7345264 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040d9c7345264 1999999, fine_ff8081819ff541ea01a040d9c7345264 2000000, fine_ff8081819ff541ea01a040d9c7345264 10000000, fine_ff8081819ff541ea01a040d9c7345264 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文
第十九条　违反本条例规定，有下列行为之一的，由县级以上林业主管部门或者森林公安机关责令其停止违法行为，并处500元以上5000元以下的罚款；造成损失的，依法承担赔偿责任：
（一）在森林防火戒严期内，在戒严区野外用火的；
（二）损坏、挪用、擅自拆除森林防火设施，堵塞防火通道，破坏森林防火林带的；
（三）未经批准在林区进行爆破作业、使用易燃易爆物品或者从事其他严重违规的野外用火行为的；
（四）单位未履行森林防火安全职责，且拒不按照整改通知书及时进行整改的。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def fine_4028abcc61277793016127f80d4b389c := inBand 50000 500000
theorem rule_4028abcc61277793016127f80d4b389c (fen : Nat) :
    fine_4028abcc61277793016127f80d4b389c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc61277793016127f80d4b389c 49999, fine_4028abcc61277793016127f80d4b389c 50000, fine_4028abcc61277793016127f80d4b389c 500000, fine_4028abcc61277793016127f80d4b389c 500001) =
    (false, true, true, false) := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文
第三十二条　单位违反本条例，应当建立民兵组织、预备役部队而拒绝建立，应当设立基层人民武装部、配备专职人民武装干部而拒绝设立、配备，擅自撤销、合并基层人民武装部，应当承担民兵、预备役工作任务而拒绝承担或者阻挠公民依法履行本条例规定的民兵义务的，由县级以上人民政府责令改正或者给予通报批评；拒不改正的，对单位主要负责人和直接主管人员给予行政处分，对单位处以2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def fine_4028abcc61277793016127f8c23e3966 := inBand 200000 2000000
theorem rule_4028abcc61277793016127f8c23e3966 (fen : Nat) :
    fine_4028abcc61277793016127f8c23e3966 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127f8c23e3966 199999, fine_4028abcc61277793016127f8c23e3966 200000, fine_4028abcc61277793016127f8c23e3966 2000000, fine_4028abcc61277793016127f8c23e3966 2000001) =
    (false, true, true, false) := by decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文
第三十六条　对国家机关办公建筑和公共建筑从事本条例第二十二条第一款规定的相关活动时，未同步实施建筑节能改造的，由县级以上建设主管部门责令限期改正；逾期未改正，情节严重的，处1万元以上3万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分，并予通报。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081817b826eb8017b86e4096208f5 := inBand 1000000 3000000
theorem rule_ff8081817b826eb8017b86e4096208f5 (fen : Nat) :
    fine_ff8081817b826eb8017b86e4096208f5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817b826eb8017b86e4096208f5 999999, fine_ff8081817b826eb8017b86e4096208f5 1000000, fine_ff8081817b826eb8017b86e4096208f5 3000000, fine_ff8081817b826eb8017b86e4096208f5 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文
第二十七条　违反本条例第十一条、第二十三条第一款规定的，由民用机场所在地的县级以上人民政府或者其委托的相关部门责令限期改正；情节严重的，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_4028abcc6127779301612810f80a5161 := inBand 2000000 10000000
theorem rule_4028abcc6127779301612810f80a5161 (fen : Nat) :
    fine_4028abcc6127779301612810f80a5161 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612810f80a5161 1999999, fine_4028abcc6127779301612810f80a5161 2000000, fine_4028abcc6127779301612810f80a5161 10000000, fine_4028abcc6127779301612810f80a5161 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文
第十一条　公民、法人和其他组织获取未公开的气候资源探测资料，应当按照国家有关规定向县级以上气象主管机构提出申请。
县级以上气象主管机构应当自收到申请之日起七日内向申请人免费提供；涉及保密内容不予提供的，应当在三日内告知申请人。
期限余量 · 「自收到申请之日起七日内」
-/
def left_2c90e5ba6200715a016486a9020901d4 := remaining .day 7
theorem rule_2c90e5ba6200715a016486a9020901d4 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a016486a9020901d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5ba6200715a016486a9020901d4 .day 6, left_2c90e5ba6200715a016486a9020901d4 .day 7, left_2c90e5ba6200715a016486a9020901d4 .day 8, left_2c90e5ba6200715a016486a9020901d4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文
第三十七条　违反本条例第三十三条第二款、第三款，水利工程管理者未按照规定组织实施除险整治方案，或者应当报废的水利工程未按照规定报废的，由县级以上人民政府水行政主管部门责令限期改正，处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081819ff54ab801a040daffd3463a := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a040daffd3463a (fen : Nat) :
    fine_ff8081819ff54ab801a040daffd3463a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040daffd3463a 1999999, fine_ff8081819ff54ab801a040daffd3463a 2000000, fine_ff8081819ff54ab801a040daffd3463a 10000000, fine_ff8081819ff54ab801a040daffd3463a 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第七十五条　在饮用水水源保护区内倾倒、堆放、贮存可能造成水体污染的固体废物和其他污染物的，由生态环境主管部门责令停止违法行为，限期清除，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081819ff54a6401a040db44ea7e7f := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a040db44ea7e7f (fen : Nat) :
    fine_ff8081819ff54a6401a040db44ea7e7f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040db44ea7e7f 4999999, fine_ff8081819ff54a6401a040db44ea7e7f 5000000, fine_ff8081819ff54a6401a040db44ea7e7f 10000000, fine_ff8081819ff54a6401a040db44ea7e7f 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文
第六十八条　违反本条例第二十三条规定，通航建筑物运行单位未按照规定编制运行方案，擅自变更运行方案，或者未按照批准的运行方案进行船舶调度的，由交通运输主管部门责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819e48b44c019efc664aa14a30 := inBand 1000000 3000000
theorem rule_ff8081819e48b44c019efc664aa14a30 (fen : Nat) :
    fine_ff8081819e48b44c019efc664aa14a30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819e48b44c019efc664aa14a30 999999, fine_ff8081819e48b44c019efc664aa14a30 1000000, fine_ff8081819e48b44c019efc664aa14a30 3000000, fine_ff8081819e48b44c019efc664aa14a30 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文
第七十二条　违反本条例第三十二条第二款规定，在汉江流域水上运输剧毒危险化学品和国家禁止通过内河运输的其他危险化学品的，由交通运输主管部门责令改正，没收违法所得，并处20万元以上200万元以下罚款，对直接负责的主管人员和其他直接责任人员处5万元以上10万元以下罚款；情节严重的，责令停业整顿，或者吊销相关许可证。
罚款区间 · 「20万元以上200万元以下罚款」
-/
def fine_ff8081819ff54ab801a040d18acc459d := inBand 20000000 200000000
theorem rule_ff8081819ff54ab801a040d18acc459d (fen : Nat) :
    fine_ff8081819ff54ab801a040d18acc459d fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040d18acc459d 19999999, fine_ff8081819ff54ab801a040d18acc459d 20000000, fine_ff8081819ff54ab801a040d18acc459d 200000000, fine_ff8081819ff54ab801a040d18acc459d 200000001) =
    (false, true, true, false) := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第四十四条　违反本条例第三十一条第三款规定，损坏或者擅自拆除采砂船舶电子信息化监控设备的，由河道采砂主管部门责令停止违法行为、限期恢复原状；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff541ea01a040d1d91651bc := inBand 1000000 3000000
theorem rule_ff8081819ff541ea01a040d1d91651bc (fen : Nat) :
    fine_ff8081819ff541ea01a040d1d91651bc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040d1d91651bc 999999, fine_ff8081819ff541ea01a040d1d91651bc 1000000, fine_ff8081819ff541ea01a040d1d91651bc 3000000, fine_ff8081819ff541ea01a040d1d91651bc 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第二十五条　申请人对法律援助机构作出不予法律援助的决定有异议的，可以自收到决定之日起15日内向主管该法律援助机构的司法行政部门申请复查，司法行政部门应当自收到复查申请之日起5日内进行复查。经复查认为申请人符合法律援助条件的，应当书面通知法律援助机构变更决定，及时向申请人提供法律援助，并告知申请人；认为不符合法律援助条件，维持法律援助机构决定的，应当将理由书面告知申请人。
期限余量 · 「自收到决定之日起15日内」
-/
def left_ff80808172b5f6e301730f0b3c742a1e := remaining .day 15
theorem rule_ff80808172b5f6e301730f0b3c742a1e (used : Nat) :
    (∃ r : Int, left_ff80808172b5f6e301730f0b3c742a1e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808172b5f6e301730f0b3c742a1e .day 14, left_ff80808172b5f6e301730f0b3c742a1e .day 15, left_ff80808172b5f6e301730f0b3c742a1e .day 16, left_ff80808172b5f6e301730f0b3c742a1e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第五十一条　出租房屋供流动人口居住的，房屋出租人或者其委托人应当与承租人签订房屋租赁合同，登记承租人姓名、身份证件种类和号码、常住户口所在地等基本信息，督促其申报居住登记，并自流动人口入住之日起七日内，将登记信息报告当地公安派出所或者社区流动人口服务和管理站；流动人口终止居住的，应当在流动人口离开后七日内报告当地公安派出所或者社区流动人口服务和管理站。
房屋出租人提供的出租房屋应当符合国家规定的安全条件，不得将房屋出租给无身份证件的人居住。
期限余量 · 「自流动人口入住之日起七日内」
-/
def left_4028abcc612777930161288e1b584475 := remaining .day 7
theorem rule_4028abcc612777930161288e1b584475 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288e1b584475 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161288e1b584475 .day 6, left_4028abcc612777930161288e1b584475 .day 7, left_4028abcc612777930161288e1b584475 .day 8, left_4028abcc612777930161288e1b584475 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文
第三十六条　违反本条例规定，未经审核擅自编制公开出版的地图的，由县级以上人民政府测绘行政主管部门责令停止编制或者销售活动，有违法所得的，没收违法所得，可并处300元以上1万元以下罚款。
罚款区间 · 「300元以上1万元以下罚款」
-/
def fine_4028abcc612777930161285c9f181bdd := inBand 30000 1000000
theorem rule_4028abcc612777930161285c9f181bdd (fen : Nat) :
    fine_4028abcc612777930161285c9f181bdd fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (fine_4028abcc612777930161285c9f181bdd 29999, fine_4028abcc612777930161285c9f181bdd 30000, fine_4028abcc612777930161285c9f181bdd 1000000, fine_4028abcc612777930161285c9f181bdd 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第十五条　经营者采用网络、电视、广播、电话、邮购、会议或者讲座等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由，但下列商品除外：
（一）消费者定作的；
（二）鲜活易腐的；
（三）在线下载或者消费者拆封的音像制品、计算机软件等数字化商品；
（四）交付的报纸、期刊。
其他根据商品性质不宜退货或者根据法律法规规定不适用无理由退货的商品，经营者应当以显著方式提示消费者，并经消费者确认。
期限余量 · 「自收到商品之日起七日内」
-/
def left_ff808081777d0c940177c9db7be14a9e := remaining .day 7
theorem rule_ff808081777d0c940177c9db7be14a9e (used : Nat) :
    (∃ r : Int, left_ff808081777d0c940177c9db7be14a9e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808081777d0c940177c9db7be14a9e .day 6, left_ff808081777d0c940177c9db7be14a9e .day 7, left_ff808081777d0c940177c9db7be14a9e .day 8, left_ff808081777d0c940177c9db7be14a9e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第五十五条　消防救援机构对有消防安全违法行为的单位、场所作出责令停止施工、停止使用、停产停业决定，或者作出撤销原同意其使用、开业决定的，应当自作出决定之日起三日内将该决定抄送有关行政管理部门。
有关行政管理部门应当自收到消防救援机构的决定之日起十日内依法处理，并将处理情况书面告知消防救援机构。
期限余量 · 「自作出决定之日起三日内」
-/
def left_ff8081817b8269ff017b86e7e6eb0d98 := remaining .day 3
theorem rule_ff8081817b8269ff017b86e7e6eb0d98 (used : Nat) :
    (∃ r : Int, left_ff8081817b8269ff017b86e7e6eb0d98 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817b8269ff017b86e7e6eb0d98 .day 2, left_ff8081817b8269ff017b86e7e6eb0d98 .day 3, left_ff8081817b8269ff017b86e7e6eb0d98 .day 4, left_ff8081817b8269ff017b86e7e6eb0d98 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第二十四条　县级以上人民政府价格主管部门应当自收到补充认定或者复核申请之日起三十日内，作出补充认定结论或者复核结论，出具补充认定结论书或者复核结论书。法律、法规另有规定或者双方另有约定的，从其规定或者约定。
期限余量 · 「自收到补充认定或者复核申请之日起三十日内」
-/
def left_ff8081818160c1520181612ab9a60399 := remaining .day 30
theorem rule_ff8081818160c1520181612ab9a60399 (used : Nat) :
    (∃ r : Int, left_ff8081818160c1520181612ab9a60399 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818160c1520181612ab9a60399 .day 29, left_ff8081818160c1520181612ab9a60399 .day 30, left_ff8081818160c1520181612ab9a60399 .day 31, left_ff8081818160c1520181612ab9a60399 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第六十一条　违反本条例第四十条第一款规定，在清江流域新建装机5万千瓦以下小水电站的，由水行政主管部门责令限期拆除；逾期不拆除的，依法强制拆除，所需费用由违法者承担，并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081819ff54a6401a040d4fe157e04 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a040d4fe157e04 (fen : Nat) :
    fine_ff8081819ff54a6401a040d4fe157e04 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040d4fe157e04 999999, fine_ff8081819ff54a6401a040d4fe157e04 1000000, fine_ff8081819ff54a6401a040d4fe157e04 10000000, fine_ff8081819ff54a6401a040d4fe157e04 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文
第六十条　违反本条例第二十二条第一款的规定，在湖泊保护区内从事填湖建房、填湖建造公园、填湖造地、围湖造田、筑坝拦汊以及其他侵占和分割水面行为的，由县级以上人民政府水行政、自然资源等主管部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处5万元以上50万元以下罚款。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def fine_ff8081819ff54ab801a040d218a045a2 := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a040d218a045a2 (fen : Nat) :
    fine_ff8081819ff54ab801a040d218a045a2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040d218a045a2 4999999, fine_ff8081819ff54ab801a040d218a045a2 5000000, fine_ff8081819ff54ab801a040d218a045a2 50000000, fine_ff8081819ff54ab801a040d218a045a2 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第四十条　确需改动市政燃气设施的，燃气经营企业应当制定改动方案，向市（州）、县（市、区）人民政府燃气管理部门提出申请。改动方案应当符合燃气专项规划，明确安全施工要求、安全防护和保障正常用气的措施。燃气管理部门应当对改动的必要性、改动方案的合理性等进行审查，自受理申请之日起二十日内依法作出行政许可决定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819ff54ab801a040d5527c45de := remaining .day 20
theorem rule_ff8081819ff54ab801a040d5527c45de (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a040d5527c45de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a040d5527c45de .day 19, left_ff8081819ff54ab801a040d5527c45de .day 20, left_ff8081819ff54ab801a040d5527c45de .day 21, left_ff8081819ff54ab801a040d5527c45de .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文
第二十八条　违反本条例第十五条第二项规定的行为，由城市市容环境卫生行政主管部门责令其纠正违法行为、采取补救措施予以清理或者清除外，并可对相关责任人处以警告、十元以上二百元以下罚款。
罚款区间 · 「十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a040cee3f04568 := inBand 1000 20000
theorem rule_ff8081819ff54ab801a040cee3f04568 (fen : Nat) :
    fine_ff8081819ff54ab801a040cee3f04568 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 19000 :=
  offset_iff 1000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a040cee3f04568 999, fine_ff8081819ff54ab801a040cee3f04568 1000, fine_ff8081819ff54ab801a040cee3f04568 20000, fine_ff8081819ff54ab801a040cee3f04568 20001) =
    (false, true, true, false) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第四十五条　前期物业服务企业应当自物业承接查验完成之日起三十日内，向房产行政主管部门备案下列资料：
（一）前期物业服务合同；
（二）物业承接查验协议；
（三）建设单位移交资料清单；
（四）查验、交接记录；
（五）其他与承接查验有关的资料。
期限余量 · 「自物业承接查验完成之日起三十日内」
-/
def left_ff8080816facb59c016fb2a4f2360dbd := remaining .day 30
theorem rule_ff8080816facb59c016fb2a4f2360dbd (used : Nat) :
    (∃ r : Int, left_ff8080816facb59c016fb2a4f2360dbd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816facb59c016fb2a4f2360dbd .day 29, left_ff8080816facb59c016fb2a4f2360dbd .day 30, left_ff8080816facb59c016fb2a4f2360dbd .day 31, left_ff8080816facb59c016fb2a4f2360dbd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第三十八条　电力设施保护区内的城镇绿化树、公路行道树的管理单位应当对可能危及电力设施安全的林木进行定期修剪，保证林木的自然生长高度与架空电力线路等电力设施之间的距离符合安全要求；未及时修剪，造成电力线路损坏或者他人人身、财产损失的，应当承担相应的责任。
电力设施所有人、管理人发现林木可能危及电力设施安全的，应当及时通知有关管理单位修剪。有关管理单位自收到通知之日起3日内应当予以修剪；不予修剪的，电力设施所有人、管理人应当进行修剪，并不补偿修剪林木的相关费用。
期限余量 · 「自收到通知之日起3日内」
-/
def left_4028abcc612777930161280ee52b4f3f := remaining .day 3
theorem rule_4028abcc612777930161280ee52b4f3f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280ee52b4f3f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161280ee52b4f3f .day 2, left_4028abcc612777930161280ee52b4f3f .day 3, left_4028abcc612777930161280ee52b4f3f .day 4, left_4028abcc612777930161280ee52b4f3f .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第二十三条　电梯维护保养单位应当设置能够满足应急救援需要的业务网点，配备与其维护保养业务相适应且具备相应资格的作业人员，并定期组织作业人员进行安全教育、技能培训和应急演练。
在业务所在地首次开展电梯维护保养工作前，电梯维护保养单位应当书面告知所在地县级人民政府市场监督管理部门，告知后即可开展维护保养工作。相关信息发生变更的，应当自变更之日起十五日内书面告知市场监督管理部门。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff808181927f0e7b01961492d5bd53fc := remaining .day 15
theorem rule_ff808181927f0e7b01961492d5bd53fc (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01961492d5bd53fc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01961492d5bd53fc .day 14, left_ff808181927f0e7b01961492d5bd53fc .day 15, left_ff808181927f0e7b01961492d5bd53fc .day 16, left_ff808181927f0e7b01961492d5bd53fc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文
第四十七条　违反本条例第十八条第一款未建立养殖档案的，或者违反本条例第三十三条第二款和第三十五条规定未建立记录的，由畜牧兽医行政主管部门责令限期改正，处2000元以上1万元以下罚款。
违反本条例第十八条第二款规定未建立养殖记录的，责令改正；逾期未改正的，给予警告，可以处2000元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff8081819ff54ab801a040cfba074587 := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a040cfba074587 (fen : Nat) :
    fine_ff8081819ff54ab801a040cfba074587 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040cfba074587 199999, fine_ff8081819ff54ab801a040cfba074587 200000, fine_ff8081819ff54ab801a040cfba074587 1000000, fine_ff8081819ff54ab801a040cfba074587 1000001) =
    (false, true, true, false) := by decide

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文
第九条　地质矿产管理部门应自收到申请人申请之日起四十日内作出决定，并通知申请人。准予登记的，申请人应在收到通知之日起四十日内到地质矿产管理部门办理采矿登记手续，并按国家规定缴纳采矿权有偿使用费。有偿使用费的收缴标准、用途和管理，按国务院的规定执行。
转让采矿权的，按照国务院规定办理转让审批手续。
期限余量 · 「自收到申请人申请之日起四十日内」
-/
def left_4028abcc612777930161285a6aa619c9 := remaining .day 40
theorem rule_4028abcc612777930161285a6aa619c9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285a6aa619c9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (left_4028abcc612777930161285a6aa619c9 .day 39, left_4028abcc612777930161285a6aa619c9 .day 40, left_4028abcc612777930161285a6aa619c9 .day 41, left_4028abcc612777930161285a6aa619c9 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文
第四十一条　信用服务机构、行业协会、其他企业事业单位和组织及其工作人员违反本条例规定，有下列行为之一的，由发展改革部门或者法律、法规规定的部门责令限期改正，没收违法所得，对单位并处5万元以上20万元以下罚款，对个人并处1万元以上5万元以下罚款；逾期不改正的，责令停业整顿、依法吊销有关许可证件或者营业执照；构成犯罪的，依法追究刑事责任：
（一）归集禁止归集的自然人、法人和其他组织的信用信息或者未经同意违法归集自然人信用信息的；
（二）将个人信用信息采集与其他服务捆绑，强迫或者变相强迫信用主体同意的；
（三）未履行保密义务以及超出法定或者约定范围披露、应用信用信息的；
（四）篡改、虚构、泄露、窃取和买卖信用信息的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc612777930161282a38f46d1d := inBand 1000000 5000000
theorem rule_4028abcc612777930161282a38f46d1d (fen : Nat) :
    fine_4028abcc612777930161282a38f46d1d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282a38f46d1d 999999, fine_4028abcc612777930161282a38f46d1d 1000000, fine_4028abcc612777930161282a38f46d1d 5000000, fine_4028abcc612777930161282a38f46d1d 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文
第五十四条　违反本条例规定，转基因种子未按照国家规定明确标注“转基因”字样、转基因生物安全证书编号的，由县级以上人民政府农业农村主管部门依据职权，责令限期改正，可以没收非法销售的产品和违法所得，并可以处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081819014e99a019058f87a5c136d := inBand 1000000 5000000
theorem rule_ff8081819014e99a019058f87a5c136d (fen : Nat) :
    fine_ff8081819014e99a019058f87a5c136d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819014e99a019058f87a5c136d 999999, fine_ff8081819014e99a019058f87a5c136d 1000000, fine_ff8081819014e99a019058f87a5c136d 5000000, fine_ff8081819014e99a019058f87a5c136d 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文
第二十条　县级以上红十字会依法接受自然人、法人和非法人组织捐赠的财产，应当向捐赠人开具由财政部门统一监（印）制的公益事业捐赠票据。捐赠人匿名或者放弃捐赠票据的，红十字会应当做好相关记录，以备查验。
捐赠人依法享受税收优惠。
捐赠人有权查询、复制其捐赠财产管理使用的有关资料，接受捐赠的红十字会应当在收到捐赠人申请之日起二十日内向捐赠人反馈有关情况。
期限余量 · 「二十日内」
-/
def left_ff8081818b288414018b59fe12d62134 := remaining .day 20
theorem rule_ff8081818b288414018b59fe12d62134 (used : Nat) :
    (∃ r : Int, left_ff8081818b288414018b59fe12d62134 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818b288414018b59fe12d62134 .day 19, left_ff8081818b288414018b59fe12d62134 .day 20, left_ff8081818b288414018b59fe12d62134 .day 21, left_ff8081818b288414018b59fe12d62134 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文
第十五条　县级以上统计部门的统计检查机构和统计检查员，有权对本行政区域内提供与使用统计资料的部门、单位和个人进行监督检查。
统计检查机构和统计检查员在规定的职权范围内执行监督、检查任务时，有权发出《统计检查查询书》，被查询单位和个人应按要求提供有关资料，并在十五日内对所查询的情况据实答复。拒不提供资料或逾期、拒绝答复的，按拒报论处。
期限余量 · 「十五日内」
-/
def left_ff808181842c261c01855285155d63cc := remaining .day 15
theorem rule_ff808181842c261c01855285155d63cc (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01855285155d63cc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c261c01855285155d63cc .day 14, left_ff808181842c261c01855285155d63cc .day 15, left_ff808181842c261c01855285155d63cc .day 16, left_ff808181842c261c01855285155d63cc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文
第三十七条　违反本条例第十四条第三款规定，建设单位未在建筑项目设计、施工、监理招标文件和合同中载明绿色建筑等级及相关要求的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期未改正的，处20万元以上50万元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def fine_ff8081818c24da9e018c5d41f93659d3 := inBand 20000000 50000000
theorem rule_ff8081818c24da9e018c5d41f93659d3 (fen : Nat) :
    fine_ff8081818c24da9e018c5d41f93659d3 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081818c24da9e018c5d41f93659d3 19999999, fine_ff8081818c24da9e018c5d41f93659d3 20000000, fine_ff8081818c24da9e018c5d41f93659d3 50000000, fine_ff8081818c24da9e018c5d41f93659d3 50000001) =
    (false, true, true, false) := by decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文
第三十六条　违反本条例第二十八条规定，损毁、擅自移动耕地质量长期定位监测点的基础设施和永久性标志的，由县级以上人民政府农业农村主管部门责令改正，恢复原状；不能恢复原状的，责令赔偿损失，并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081819ff54ab801a040d1539d459c := inBand 100000 500000
theorem rule_ff8081819ff54ab801a040d1539d459c (fen : Nat) :
    fine_ff8081819ff54ab801a040d1539d459c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a040d1539d459c 99999, fine_ff8081819ff54ab801a040d1539d459c 100000, fine_ff8081819ff54ab801a040d1539d459c 500000, fine_ff8081819ff54ab801a040d1539d459c 500001) =
    (false, true, true, false) := by decide

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文
第三十七条　违反本条例第二十一条第一款规定，城镇公共供水单位自用水率或者管网漏损率不符合国家标准的，由水行政主管部门责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff541ea01a040d25b8e51cb := inBand 1000000 3000000
theorem rule_ff8081819ff541ea01a040d25b8e51cb (fen : Nat) :
    fine_ff8081819ff541ea01a040d25b8e51cb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040d25b8e51cb 999999, fine_ff8081819ff541ea01a040d25b8e51cb 1000000, fine_ff8081819ff541ea01a040d25b8e51cb 3000000, fine_ff8081819ff541ea01a040d25b8e51cb 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文
第五十二条　违反本条例第四十三条第四款规定的，由县级以上药品监督管理部门给予警告，责令限期改正；情节严重的，处5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def fine_ff8081818160c35a0181612496c80336 := inBand 500000 3000000
theorem rule_ff8081818160c35a0181612496c80336 (fen : Nat) :
    fine_ff8081818160c35a0181612496c80336 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081818160c35a0181612496c80336 499999, fine_ff8081818160c35a0181612496c80336 500000, fine_ff8081818160c35a0181612496c80336 3000000, fine_ff8081818160c35a0181612496c80336 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文
第二十九条　在有钉螺地带放养牛、羊、猪等家畜的，由县级人民政府农业主管部门给予警告，拒不改正的，处以50元以上200元以下的罚款；对放养的家畜可予以暂扣并进行强制检疫，经检疫已感染血吸虫病的，应当依照有关规定，督促家畜所有人及时淘汰处置。
罚款区间 · 「50元以上200元以下的罚款」
-/
def fine_4028abcc612777930161280c4de84cd1 := inBand 5000 20000
theorem rule_4028abcc612777930161280c4de84cd1 (fen : Nat) :
    fine_4028abcc612777930161280c4de84cd1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc612777930161280c4de84cd1 4999, fine_4028abcc612777930161280c4de84cd1 5000, fine_4028abcc612777930161280c4de84cd1 20000, fine_4028abcc612777930161280c4de84cd1 20001) =
    (false, true, true, false) := by decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文
第二十八条　行政执法机关对依法应当受理的许可、确认、裁决等申请事项，应当在法律、法规、规章规定的期限内审查、办结。
法律、法规、规章对审查和办结期限未作明确规定的，行政执法机关应当在收到申请之日起5日内进行审查，对因不符合法定条件不能办理的，应当书面告知当事人不予办理的依据和理由；对符合法定条件的，应当自受理申请之日起20日内办结；20日内不能办结的，经本机关负责人批准，可以延长10日，并应当将延长期限的理由告知申请人。
期限余量 · 「自受理申请之日起20日内」
-/
def left_4028abcc612777930161285d2ec61c6a := remaining .day 20
theorem rule_4028abcc612777930161285d2ec61c6a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285d2ec61c6a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161285d2ec61c6a .day 19, left_4028abcc612777930161285d2ec61c6a .day 20, left_4028abcc612777930161285d2ec61c6a .day 21, left_4028abcc612777930161285d2ec61c6a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文
第二十五条　违反本条例规定，有下列行为之一的，由县级以上资源综合利用行政主管部门责令限期改正，逾期不改的，处以罚款：
（一）涉及资源综合利用的建设项目不执行综合利用工程与主体工程"三同时"的；
（二）企业自身不利用废弃物，又不支持其他企业利用的；
（三）违反本条例第十四条规定，不利用粉煤灰或煤矸石的；
（四）违反本条例第十五条规定，逾期不进行改造，不掺用粉煤灰、煤矸石的；
有前款第（一）项行为的，对建设业主处以主体工程投资总额的千分之一以上千分之五以下的罚款，对审批部门、验收部门依法追究行政责任；有第（二）项、第（四）项行为的，处以五千元以上三万元以下的罚款；有第（三）项行为的，处以一万元以上五万元以下的罚款。
违反本条例规定，其他法律法规已有处罚规定的，从其规定。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612869dad2286e := inBand 1000000 5000000
theorem rule_4028abcc6127779301612869dad2286e (fen : Nat) :
    fine_4028abcc6127779301612869dad2286e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612869dad2286e 999999, fine_4028abcc6127779301612869dad2286e 1000000, fine_4028abcc6127779301612869dad2286e 5000000, fine_4028abcc6127779301612869dad2286e 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第二十九条　从事机动车综合性能检测、汽车租赁、装卸搬运、道路运输代理、货运配载信息服务、仓储理货、商品车发送业务的，应当自取得营业执照之日起30日内向所在地县级运管机构备案。
期限余量 · 「自取得营业执照之日起30日内」
-/
def left_ff8081817b826c87017b86d2f6b8083b := remaining .day 30
theorem rule_ff8081817b826c87017b86d2f6b8083b (used : Nat) :
    (∃ r : Int, left_ff8081817b826c87017b86d2f6b8083b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b826c87017b86d2f6b8083b .day 29, left_ff8081817b826c87017b86d2f6b8083b .day 30, left_ff8081817b826c87017b86d2f6b8083b .day 31, left_ff8081817b826c87017b86d2f6b8083b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第四十七条　邮政企业、快递企业应当建立和完善服务质量管理制度，向社会公布监督投诉电话、信箱，接受用户监督。对用户的举报和投诉，应当及时受理，并自受理之日起7日内答复用户。
用户对于邮政企业、快递企业处理结果不满意的，可以向邮政管理部门进行申诉。邮政管理部门应当及时依法处理，自接到申诉之日起30日内作出答复。
被申诉企业对邮政管理部门转办的申诉应当及时、妥善处理，自收到转办申诉之日起10日内向邮政管理部门答复处理结果。
期限余量 · 「自受理之日起7日内」
-/
def left_ff8081818160c152018161265ffb0342 := remaining .day 7
theorem rule_ff8081818160c152018161265ffb0342 (used : Nat) :
    (∃ r : Int, left_ff8081818160c152018161265ffb0342 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818160c152018161265ffb0342 .day 6, left_ff8081818160c152018161265ffb0342 .day 7, left_ff8081818160c152018161265ffb0342 .day 8, left_ff8081818160c152018161265ffb0342 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文
第二十五条　铁路运输企业应当依法公布涉及铁路安全管理有关事项办理的依据、渠道、程序、期限以及需要提供的全部资料、办理部门联系方式等信息，优化服务流程，提高服务效能。前款规定的事项，铁路运输企业应当自收到全部资料之日起二十日内作出答复，法律、法规另有规定的除外。需要开展安全评估或者专家论证的，评估论证时间不计算在答复时限内，但是应当告知评估论证所需时间；超过六十日的，应当说明理由。
期限余量 · 「自收到全部资料之日起二十日内」
-/
def left_ff8081819ff54a6401a040dbe0b57e91 := remaining .day 20
theorem rule_ff8081819ff54a6401a040dbe0b57e91 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a040dbe0b57e91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54a6401a040dbe0b57e91 .day 19, left_ff8081819ff54a6401a040dbe0b57e91 .day 20, left_ff8081819ff54a6401a040dbe0b57e91 .day 21, left_ff8081819ff54a6401a040dbe0b57e91 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文
第五十五条　违反本条例第二十条第一款规定，载运散装液体危险货物的船舶未按照规定对货物处所进行清洗的，由船舶污染防治主管部门责令改正，处5万元以上10万元以下罚款；拒不改正的，责令停航整顿。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081819ff54a6401a040dc29d57ea7 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a040dc29d57ea7 (fen : Nat) :
    fine_ff8081819ff54a6401a040dc29d57ea7 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040dc29d57ea7 4999999, fine_ff8081819ff54a6401a040dc29d57ea7 5000000, fine_ff8081819ff54a6401a040dc29d57ea7 10000000, fine_ff8081819ff54a6401a040dc29d57ea7 10000001) =
    (false, true, true, false) := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文
第四十五条　违反本条例第十三条规定，未按照要求建设专用地震监测台网和强震动设施的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处5000元以上5万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612811869951fe := inBand 500000 5000000
theorem rule_4028abcc6127779301612811869951fe (fen : Nat) :
    fine_4028abcc6127779301612811869951fe fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612811869951fe 499999, fine_4028abcc6127779301612811869951fe 500000, fine_4028abcc6127779301612811869951fe 5000000, fine_4028abcc6127779301612811869951fe 5000001) =
    (false, true, true, false) := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第三十二条　用人单位应当自集体合同生效之日起五日内以适当形式向全体职工公布。职工一方应当将生效的集体合同文本报上一级工会备案。
期限余量 · 「自集体合同生效之日起五日内」
-/
def left_ff808181927f1276019614a170082641 := remaining .day 5
theorem rule_ff808181927f1276019614a170082641 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019614a170082641 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f1276019614a170082641 .day 4, left_ff808181927f1276019614a170082641 .day 5, left_ff808181927f1276019614a170082641 .day 6, left_ff808181927f1276019614a170082641 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文
第十三条　气象主管机构应当按照国家有关规定受理防雷装置设计审核申请，并自受理申请之日起十个工作日内完成审核。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff8080816ea719d7016eb155d8aa63e8 := remaining .workday 10
theorem rule_ff8080816ea719d7016eb155d8aa63e8 (used : Nat) :
    (∃ r : Int, left_ff8080816ea719d7016eb155d8aa63e8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816ea719d7016eb155d8aa63e8 .workday 9, left_ff8080816ea719d7016eb155d8aa63e8 .workday 10, left_ff8080816ea719d7016eb155d8aa63e8 .workday 11, left_ff8080816ea719d7016eb155d8aa63e8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文
第二十一条　县级以上人民政府文化主管部门应当将拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。公示期不得少于二十日。
公示期间，公民、法人和其他组织有异议的，应当书面提出。县级以上人民政府文化主管部门经过调查，认为异议不成立的，应当自收到异议之日起三十日内书面告知异议人并说明理由；认为异议成立的，应当按照规定程序重新组织评审。
期限余量 · 「自收到异议之日起三十日内」
-/
def left_4028abcc6127779301612811a4985220 := remaining .day 30
theorem rule_4028abcc6127779301612811a4985220 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612811a4985220 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612811a4985220 .day 29, left_4028abcc6127779301612811a4985220 .day 30, left_4028abcc6127779301612811a4985220 .day 31, left_4028abcc6127779301612811a4985220 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文
第二十六条　教唆、胁迫、协助他人窃电或者向他人传授窃电方法的，由电力行政主管部门责令停止违法行为，没收违法所得，并处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_4028abcc612777930161280764974935 := inBand 50000 500000
theorem rule_4028abcc612777930161280764974935 (fen : Nat) :
    fine_4028abcc612777930161280764974935 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161280764974935 49999, fine_4028abcc612777930161280764974935 50000, fine_4028abcc612777930161280764974935 500000, fine_4028abcc612777930161280764974935 500001) =
    (false, true, true, false) := by decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文
第三十六条　未经批准从事本条例第二十四条第一款所列活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他生态修复措施，没收违法所得，并处5万元以上10万元以下罚款；情节严重的，并处10万元以上20万元以下罚款。
违反本条例第二十四条第二款规定，对景物、水体、林草植被、野生动植物资源和地形地貌造成破坏的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他生态修复措施，处2万元以上10万元以下罚款。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def fine_ff8081819ff54a6401a040d117157dad := inBand 10000000 20000000
theorem rule_ff8081819ff54a6401a040d117157dad (fen : Nat) :
    fine_ff8081819ff54a6401a040d117157dad fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040d117157dad 9999999, fine_ff8081819ff54a6401a040d117157dad 10000000, fine_ff8081819ff54a6401a040d117157dad 20000000, fine_ff8081819ff54a6401a040d117157dad 20000001) =
    (false, true, true, false) := by decide

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文
第七十七条　食用农产品集中交易市场开办者违反本条例第二十九条规定的，由县级以上人民政府食品安全监督管理部门责令改正，予以警告；拒不改正的，处1万元以上3万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a040daa5e57e73 := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a040daa5e57e73 (fen : Nat) :
    fine_ff8081819ff54a6401a040daa5e57e73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040daa5e57e73 999999, fine_ff8081819ff54a6401a040daa5e57e73 1000000, fine_ff8081819ff54a6401a040daa5e57e73 3000000, fine_ff8081819ff54a6401a040daa5e57e73 3000001) =
    (false, true, true, false) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文
第四十九条　清障施救服务单位违反清障施救服务标准和规程的，由省人民政府交通运输主管部门责令改正，并可处1000元以上5000元以下的罚款；情节严重的，取消清障施救服务资格。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_ff808181844232f701855288326e261f := inBand 100000 500000
theorem rule_ff808181844232f701855288326e261f (fen : Nat) :
    fine_ff808181844232f701855288326e261f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181844232f701855288326e261f 99999, fine_ff808181844232f701855288326e261f 100000, fine_ff808181844232f701855288326e261f 500000, fine_ff808181844232f701855288326e261f 500001) =
    (false, true, true, false) := by decide

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文
第五十九条　违反本条例第三十一条第一款规定的，由国家公园管理机构责令停止建设、限期拆除、采取生态修复措施，没收违法所得，并处50万元以上150万元以下罚款。
罚款区间 · 「50万元以上150万元以下罚款」
-/
def fine_ff8081819ff541ea01a040dc70db52a1 := inBand 50000000 150000000
theorem rule_ff8081819ff541ea01a040dc70db52a1 (fen : Nat) :
    fine_ff8081819ff541ea01a040dc70db52a1 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 100000000 :=
  offset_iff 50000000 150000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040dc70db52a1 49999999, fine_ff8081819ff541ea01a040dc70db52a1 50000000, fine_ff8081819ff541ea01a040dc70db52a1 150000000, fine_ff8081819ff541ea01a040dc70db52a1 150000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
