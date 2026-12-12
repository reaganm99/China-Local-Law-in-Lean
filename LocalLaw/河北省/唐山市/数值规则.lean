import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文
第三十三条　对涉企行政执法行为的投诉举报，依法移交行政执法监督机关监督处理。行政执法监督机关经核实认为需要整改处理的，应当核发《行政执法监督通知书》。被监督机关应当自收到《行政执法监督通知书》之日起三十日内整改落实，并向行政执法监督机关报送整改落实情况；对涉企投诉举报中的重大违纪违法问题线索，依法按照程序移交纪检监察机关、司法机关核查处理。
期限余量 · 「自收到《行政执法监督通知书》之日起三十日内」
-/
def left_ff80818199e72c4f019a04a598856185 := remaining .day 30
theorem rule_ff80818199e72c4f019a04a598856185 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a04a598856185 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72c4f019a04a598856185 .day 29, left_ff80818199e72c4f019a04a598856185 .day 30, left_ff80818199e72c4f019a04a598856185 .day 31, left_ff80818199e72c4f019a04a598856185 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文
第五条　本市依托河北省统一的企业开办平台，在不改变原登记机关的前提下，由受理申请的首问办理机关指导申请人自愿选择线上或线下方式办理，打破地域限制，推行企业开办“市县同权，全市域通办”。
申请人可以一次性申请办理营业执照、公章刻制、发票申领、参保用工登记、公积金缴存、银行预约开户等业务，申请材料齐全且符合法定形式的，有关单位应当当场办结；不能当场办结的，应当在一个工作日内办结。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f09310193b4636c6c3754 := remaining .workday 1
theorem rule_ff808181927f09310193b4636c6c3754 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193b4636c6c3754 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f09310193b4636c6c3754 .workday 0, left_ff808181927f09310193b4636c6c3754 .workday 1, left_ff808181927f09310193b4636c6c3754 .workday 2, left_ff808181927f09310193b4636c6c3754 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文
第三十条　企业及其有关人员在科技进步活动中采取欺骗手段，骗取优惠待遇、奖励或者牟取非法利益的，由科技行政管理部门或者其他有关部门责令改正，取消其优惠待遇、奖励；没收其非法所得；追回被骗取的资金，并对企业处以骗取资金额百分之十到百分之五十的罚款，对直接责任人员处以三千元以上五万元以下的罚款；涉嫌犯罪的，移交司法机关处理。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161281c4f795d72 := inBand 300000 5000000
theorem rule_4028abcc612777930161281c4f795d72 (fen : Nat) :
    fine_4028abcc612777930161281c4f795d72 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281c4f795d72 299999, fine_4028abcc612777930161281c4f795d72 300000, fine_4028abcc612777930161281c4f795d72 5000000, fine_4028abcc612777930161281c4f795d72 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第四十六条　市、县级人民政府应当建立旅游工作综合协调机制。旅游主管部门应当建立健全旅游投诉受理制度，公布旅游投诉电话等，依法开展旅游市场监察，打击违法、违规经营，维护旅游市场秩序。
对旅游投诉，能够当场处理的，应当及时处理；情况复杂不能当场处理的，应当在五日内作出是否受理的决定；不予受理的，应当书面说明理由。对应当由其他行政部门处理的，应及时转交有关部门处理，并告知投诉者。对受理的旅游投诉，应当自受理之日起三十日内作出处理决定。特殊情况确需延期的，应当告知投诉者理由，但延长期限不得超过三十日。
旅游服务质量保证金赔偿标准按照国家有关规定执行。
期限余量 · 「自受理之日起三十日内」
-/
def left_2c90e5ba6a291d8f016cd244c7cb4a1b := remaining .day 30
theorem rule_2c90e5ba6a291d8f016cd244c7cb4a1b (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016cd244c7cb4a1b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba6a291d8f016cd244c7cb4a1b .day 29, left_2c90e5ba6a291d8f016cd244c7cb4a1b .day 30, left_2c90e5ba6a291d8f016cd244c7cb4a1b .day 31, left_2c90e5ba6a291d8f016cd244c7cb4a1b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第二十四条　以营利为目的、在固定场所从事犬只养殖、交易、寄养、训练等经营活动的，应当具备国家规定的动物防疫条件，建立登记档案并如实记录相关信息，依法办理登记注册，并自登记注册之日起三十日内到所在地县级以上公安机关备案。
犬只养殖、交易、寄养、训练等场所不得设在生活饮用水的水源保护区、风景名胜区、自然保护区的核心区和缓冲区、住宅小区或者学校附近以及其他人口密集的区域。
期限余量 · 「自登记注册之日起三十日内」
-/
def left_ff8081817bc3006d017bc9752a6910c6 := remaining .day 30
theorem rule_ff8081817bc3006d017bc9752a6910c6 (used : Nat) :
    (∃ r : Int, left_ff8081817bc3006d017bc9752a6910c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817bc3006d017bc9752a6910c6 .day 29, left_ff8081817bc3006d017bc9752a6910c6 .day 30, left_ff8081817bc3006d017bc9752a6910c6 .day 31, left_ff8081817bc3006d017bc9752a6910c6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文
第三十五条　违反本条例规定，由乡（镇）人民政府或者县级以上人民政府农经管理部门依照职权对责任人员按照下列规定进行处理；涉嫌犯罪的，移送司法机关处理：
（一）违反第八条规定的，责令限期改正，造成经济损失的，责令予以赔偿，并对行为人处以损失金额百分之十至百分之二十的罚款；
（二）违反第十二条、第十七条第一款第四项、第五项规定的，责令限期改正，造成经济损失的，责令予以赔偿，并处主要责任人上年度报酬百分之十至百分之二十的罚款；
（三）违反第十七条第二款、第十八条、第十九条、第二十条、第二十三条、第二十四条、第三十一条、第三十二条、第三十三条、第三十四条规定的，对主要责任人员进行批评教育，并责令限期改正；
（四）违反第二十一条规定的，责令限期改正，造成经济损失的，责令予以赔偿；
（五）违反第二十二条规定的，责令限期改正，对其直接负责的主管人员和其他直接责任人员处以违法金额百分之十至百分之三十的罚款；
（六）违反第二十六条规定，责令限期改正；对拒不办理移交手续的，处三百元以上三千元以下的罚款；对隐匿或者故意损毁依法应当保存的账簿、凭证和档案的，视情节轻重，处三千元以上五万元以下的罚款；
（七）违反第二十九条规定，拒不撤换不合格的财会人员的，责令限期改正，逾期不改正的，对其直接负责的主管人员和其他直接责任人员处三百元以上五百元以下的罚款。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161287185e82f98 := inBand 300000 5000000
theorem rule_4028abcc612777930161287185e82f98 (fen : Nat) :
    fine_4028abcc612777930161287185e82f98 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_4028abcc612777930161287185e82f98 299999, fine_4028abcc612777930161287185e82f98 300000, fine_4028abcc612777930161287185e82f98 5000000, fine_4028abcc612777930161287185e82f98 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第十二条　市、县级人民政府及其民政部门批准的地名，自批准之日起十五日内，由其人民政府民政部门向社会公告；市、县级人民政府其他有关部门批准的地名，自按照规定报送备案之日起十五日内，由同级人民政府民政部门向社会公告。
地名命名、更名公告应当通过政府网站、政务新媒体以及报刊、广播、电视等途径发布，并在国家地名信息库发布。
期限余量 · 「自批准之日起十五日内」
-/
def left_ff8081819e48b44c019eca27cbf87232 := remaining .day 15
theorem rule_ff8081819e48b44c019eca27cbf87232 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019eca27cbf87232 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819e48b44c019eca27cbf87232 .day 14, left_ff8081819e48b44c019eca27cbf87232 .day 15, left_ff8081819e48b44c019eca27cbf87232 .day 16, left_ff8081819e48b44c019eca27cbf87232 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第四十四条　市人大及其常委会通过的法规，应当自通过之日起三十日内，报请省人大常委会审查批准。
报请批准法规和发布公告的具体工作，由常委会法制工作机构负责办理。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff808181971b86bf01979abb6f423d32 := remaining .day 30
theorem rule_ff808181971b86bf01979abb6f423d32 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf01979abb6f423d32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b86bf01979abb6f423d32 .day 29, left_ff808181971b86bf01979abb6f423d32 .day 30, left_ff808181971b86bf01979abb6f423d32 .day 31, left_ff808181971b86bf01979abb6f423d32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第四十二条　市、县（市）人民政府城乡规划主管部门自受理之日起三十个工作日内审查完毕，对符合城乡规划和有关技术规定的核发建设项目选址意见书。
市、县（市）人民政府城乡规划主管部门根据建设项目的性质、规模和城乡规划要求，可以组织现场踏勘，审查建设项目选址方案。
期限余量 · 「自受理之日起三十个工作日内」
-/
def left_4028abcc612777930161281cbff65df2 := remaining .workday 30
theorem rule_4028abcc612777930161281cbff65df2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281cbff65df2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc612777930161281cbff65df2 .workday 29, left_4028abcc612777930161281cbff65df2 .workday 30, left_4028abcc612777930161281cbff65df2 .workday 31, left_4028abcc612777930161281cbff65df2 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文
第十五条　在城区设置各类户外广告、电子翻板、指示牌、标语牌、霓虹灯、招牌、标牌、灯箱、画廊、橱窗、条幅、旗帜、充气装置、实物造型应当保持安全牢固、整洁美观。未按城市市容和环境卫生主管部门有关规定设置、清洗、更换或者存在危险隐患的，责令改正；拒不改正的，处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819aedd759019b024ec4d71788 := inBand 100000 200000
theorem rule_ff8081819aedd759019b024ec4d71788 (fen : Nat) :
    fine_ff8081819aedd759019b024ec4d71788 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819aedd759019b024ec4d71788 99999, fine_ff8081819aedd759019b024ec4d71788 100000, fine_ff8081819aedd759019b024ec4d71788 200000, fine_ff8081819aedd759019b024ec4d71788 200001) =
    (false, true, true, false) := by decide

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文
第三十条　城市绿化行政主管部门应当设立投诉和举报途径并向社会公布，自接到投诉举报之日起十个工作日内对投诉举报事项依法办理，并将办理情况反馈投诉举报人。
任何单位或者个人有权对破坏城市绿化及绿化设施的行为进行投诉和举报。
期限余量 · 「自接到投诉举报之日起十个工作日内」
-/
def left_ff8081818c24da9e018ca52536ad6bc1 := remaining .workday 10
theorem rule_ff8081818c24da9e018ca52536ad6bc1 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018ca52536ad6bc1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24da9e018ca52536ad6bc1 .workday 9, left_ff8081818c24da9e018ca52536ad6bc1 .workday 10, left_ff8081818c24da9e018ca52536ad6bc1 .workday 11, left_ff8081818c24da9e018ca52536ad6bc1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文
第十三条　本市行政区域内鼓励秸秆肥料化、饲料化、能源化、基料化、原料化利用，全面禁止露天焚烧秸秆，加快建立秸秆收集储运体系。露天焚烧秸秆、落叶、枯草等产生烟尘污染物质的，由县级人民政府确定的监督管理部门或者乡镇人民政府责令改正，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081817bf35874017c1091ef981f6e := inBand 50000 200000
theorem rule_ff8081817bf35874017c1091ef981f6e (fen : Nat) :
    fine_ff8081817bf35874017c1091ef981f6e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817bf35874017c1091ef981f6e 49999, fine_ff8081817bf35874017c1091ef981f6e 50000, fine_ff8081817bf35874017c1091ef981f6e 200000, fine_ff8081817bf35874017c1091ef981f6e 200001) =
    (false, true, true, false) := by decide

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文
第三十四条　违反本条例规定，擅自迁移、拆除工业遗产的，由所在地人民政府工业和信息化主管部门责令改正，造成严重后果的，处二十万元以上五十万元以下罚款；造成工业遗产核心物项损毁的，依法承担民事责任，构成犯罪的依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff808081752b7d4301756e2e1bea3fee := inBand 20000000 50000000
theorem rule_ff808081752b7d4301756e2e1bea3fee (fen : Nat) :
    fine_ff808081752b7d4301756e2e1bea3fee fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff808081752b7d4301756e2e1bea3fee 19999999, fine_ff808081752b7d4301756e2e1bea3fee 20000000, fine_ff808081752b7d4301756e2e1bea3fee 50000000, fine_ff808081752b7d4301756e2e1bea3fee 50000001) =
    (false, true, true, false) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第四十五条　违反本条例第三十四条规定的，由市政工程设施主管部门责令限期改正，对个人处以二百元以上一千元以下的罚款；对单位处以一千元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def fine_ff8081819aedd759019b024e5b621782 := inBand 100000 3000000
theorem rule_ff8081819aedd759019b024e5b621782 (fen : Nat) :
    fine_ff8081819aedd759019b024e5b621782 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff8081819aedd759019b024e5b621782 99999, fine_ff8081819aedd759019b024e5b621782 100000, fine_ff8081819aedd759019b024e5b621782 3000000, fine_ff8081819aedd759019b024e5b621782 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文
第十九条　违反本条例规定，擅自设置、移动、遮挡、污损截瘫疗养院保护标志的，由市住房和城乡建设部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818180641e1401806a4f164e1001 := inBand 1000000 5000000
theorem rule_ff80818180641e1401806a4f164e1001 (fen : Nat) :
    fine_ff80818180641e1401806a4f164e1001 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818180641e1401806a4f164e1001 999999, fine_ff80818180641e1401806a4f164e1001 1000000, fine_ff80818180641e1401806a4f164e1001 5000000, fine_ff80818180641e1401806a4f164e1001 5000001) =
    (false, true, true, false) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第五十五条　违反本条例第三十七条规定，由县级以上人民政府房地产主管部门责令限期改正，没收违法所得；逾期不改正的，没收违法所得，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181791bc99d017955c1d3a61538 := inBand 1000000 3000000
theorem rule_ff808181791bc99d017955c1d3a61538 (fen : Nat) :
    fine_ff808181791bc99d017955c1d3a61538 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181791bc99d017955c1d3a61538 999999, fine_ff808181791bc99d017955c1d3a61538 1000000, fine_ff808181791bc99d017955c1d3a61538 3000000, fine_ff808181791bc99d017955c1d3a61538 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文
第四十五条　出租车驾驶人员违反本条例第七条第二十四项规定的，由交通运输管理部门责令改正，并处以二百元以上五百元以下罚款；情节严重的，处以五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081817bf35707017c109907ee24e9 := inBand 20000 50000
theorem rule_ff8081817bf35707017c109907ee24e9 (fen : Nat) :
    fine_ff8081817bf35707017c109907ee24e9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081817bf35707017c109907ee24e9 19999, fine_ff8081817bf35707017c109907ee24e9 20000, fine_ff8081817bf35707017c109907ee24e9 50000, fine_ff8081817bf35707017c109907ee24e9 50001) =
    (false, true, true, false) := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文
第二十五条　违反本办法第十条第一、二款规定的，由县级以上人民政府水行政主管部门责令其停止违法行为，并可处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc6127779301612878b8f03647 := inBand 50000 200000
theorem rule_4028abcc6127779301612878b8f03647 (fen : Nat) :
    fine_4028abcc6127779301612878b8f03647 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc6127779301612878b8f03647 49999, fine_4028abcc6127779301612878b8f03647 50000, fine_4028abcc6127779301612878b8f03647 200000, fine_4028abcc6127779301612878b8f03647 200001) =
    (false, true, true, false) := by decide

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文
第十条　住房和城乡建设部门对下列行为进行管理和处罚：
（一）建设单位要求建筑设计单位或者建筑施工企业，对消防车通道降低消防技术标准进行设计、施工的；
（二）建筑设计单位不按照消防技术标准强制性要求设计消防车通道的；
（三）建筑施工企业不按照消防设计文件和消防技术标准施工，降低消防车通道施工质量的；
（四）工程监理单位与建设单位或者建筑施工企业串通，弄虚作假，降低消防车通道施工质量的；
（五）建筑施工企业未按照国家消防安全管理制度和操作规程设置与建设进度相适应的临时消防车通道的。
违反第一项至第四项规定的，责令改正或者停止施工，并处以一万元以上十万元以下罚款。违反第五项规定的，责令改正，处以一千元以上五千元以下罚款；情节严重的，处以五千元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181915044450191691f07ce304b := inBand 1000000 10000000
theorem rule_ff808181915044450191691f07ce304b (fen : Nat) :
    fine_ff808181915044450191691f07ce304b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181915044450191691f07ce304b 999999, fine_ff808181915044450191691f07ce304b 1000000, fine_ff808181915044450191691f07ce304b 10000000, fine_ff808181915044450191691f07ce304b 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文
第四十三条　违反本条例第十三条规定，港口岸线使用人取得港口岸线使用权后未按规定投入开发建设的，由市海洋口岸和港航行政管理部门责令限期改正；逾期不改正的，由市海洋口岸和港航行政管理部门依法提请撤销港口岸线使用批准文件，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8080816fbc57c1016fc5a5b21b0cce := inBand 1000000 3000000
theorem rule_ff8080816fbc57c1016fc5a5b21b0cce (fen : Nat) :
    fine_ff8080816fbc57c1016fc5a5b21b0cce fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fc5a5b21b0cce 999999, fine_ff8080816fbc57c1016fc5a5b21b0cce 1000000, fine_ff8080816fbc57c1016fc5a5b21b0cce 3000000, fine_ff8080816fbc57c1016fc5a5b21b0cce 3000001) =
    (false, true, true, false) := by decide

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文
第二十九条　病媒生物预防控制服务机构使用药物、器械不符合国家规定或者使用违禁药品的，由卫生健康主管部门责令限期改正；逾期不改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181915044450191692378853070 := inBand 200000 500000
theorem rule_ff808181915044450191692378853070 (fen : Nat) :
    fine_ff808181915044450191692378853070 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181915044450191692378853070 199999, fine_ff808181915044450191692378853070 200000, fine_ff808181915044450191692378853070 500000, fine_ff808181915044450191692378853070 500001) =
    (false, true, true, false) := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第七十四条　业主转让或者出租物业时，应当将管理规约内容、物业服务费用标准等事项告知受让人或者承租人，并自物业转让合同或者租赁合同签订之日起十五日内，将物业转让或者出租情况告知业主委员会和物业服务人。
期限余量 · 「自物业转让合同或者租赁合同签订之日起十五日内」
-/
def left_ff8081819aedd63e019b0242909812c4 := remaining .day 15
theorem rule_ff8081819aedd63e019b0242909812c4 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b0242909812c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819aedd63e019b0242909812c4 .day 14, left_ff8081819aedd63e019b0242909812c4 .day 15, left_ff8081819aedd63e019b0242909812c4 .day 16, left_ff8081819aedd63e019b0242909812c4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文
第二十八条　单位或者个人违反本条例第八条第（二）项、第（三）项规定的，由卫生行政主管部门没收无偿献血证，并处以五百元以上五千元以下的罚款；涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161287b5a18379d := inBand 50000 500000
theorem rule_4028abcc612777930161287b5a18379d (fen : Nat) :
    fine_4028abcc612777930161287b5a18379d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161287b5a18379d 49999, fine_4028abcc612777930161287b5a18379d 50000, fine_4028abcc612777930161287b5a18379d 500000, fine_4028abcc612777930161287b5a18379d 500001) =
    (false, true, true, false) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第四十九条　违反本条例第二十八条规定，排污单位主要负责人未按照规定履行环境保护管理职责，由生态环境主管部门予以警告，责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181844232f70185763f26d15d3d := inBand 1000000 10000000
theorem rule_ff808181844232f70185763f26d15d3d (fen : Nat) :
    fine_ff808181844232f70185763f26d15d3d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181844232f70185763f26d15d3d 999999, fine_ff808181844232f70185763f26d15d3d 1000000, fine_ff808181844232f70185763f26d15d3d 10000000, fine_ff808181844232f70185763f26d15d3d 10000001) =
    (false, true, true, false) := by decide

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文
第四十七条　信用主体认为其公共信用信息的归集、存储或者提供存在错误、遗漏等情形，或者侵犯其商业秘密、个人隐私以及其他合法权益的，可以向公共信用信息提供主体提出书面异议申请，并提交相关证明材料。公共信用信息提供主体应当依据相关规定及时处理，对核查属实的，予以更正或者删除，并告知申请人。
信用主体的公共信用信息归集后，认定信用主体信用状况的判决书、裁定书、行政处罚决定书等生效法律文书被依法撤销、变更或者确认无效的，原公共信用信息提供主体应当自知道或者应当知道撤销、变更或者确认无效的法律文书生效之日起五个工作日内告知公共信用信息平台，公共信用信息平台应当在三个工作日内撤销或者变更该信用信息。
鼓励非公共信用信息提供主体建立健全异议处理机制。
期限余量 · 「自知道或者应当知道撤销、变更或者确认无效的法律文书生效之日起五个工作日内」
-/
def left_ff8081818c24da9e018ca51f37746b74 := remaining .workday 5
theorem rule_ff8081818c24da9e018ca51f37746b74 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018ca51f37746b74 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24da9e018ca51f37746b74 .workday 4, left_ff8081818c24da9e018ca51f37746b74 .workday 5, left_ff8081818c24da9e018ca51f37746b74 .workday 6, left_ff8081818c24da9e018ca51f37746b74 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第三十九条　对协商过程中发生的争议，协商一方或者双方均可以提请本方上级进行协调处理，申请应当以书面形式提出。人力资源社会保障行政部门、工会、企业代表组织接到申请后，应当在三个工作日内通知其他各方，并自受理之日起十五日内处理完毕。争议复杂需要延期的，延长期限不得超过十五日。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff8081818364d9f6018408117609674d := remaining .day 15
theorem rule_ff8081818364d9f6018408117609674d (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f6018408117609674d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818364d9f6018408117609674d .day 14, left_ff8081818364d9f6018408117609674d .day 15, left_ff8081818364d9f6018408117609674d .day 16, left_ff8081818364d9f6018408117609674d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文
第十二条　洗车、洗浴、游泳馆、高尔夫球场、人工滑雪场等高耗水服务业用水单位，应当严格执行用水定额，采用完善的节约用水和循环用水技术、工艺和设备。
未采用节约用水和循环用水技术、工艺和设备的，由市、县级人民政府水行政主管部门责令限期改正，处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff8081818e750bc6018ed00698ae5214 := inBand 1000000 2000000
theorem rule_ff8081818e750bc6018ed00698ae5214 (fen : Nat) :
    fine_ff8081818e750bc6018ed00698ae5214 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081818e750bc6018ed00698ae5214 999999, fine_ff8081818e750bc6018ed00698ae5214 1000000, fine_ff8081818e750bc6018ed00698ae5214 2000000, fine_ff8081818e750bc6018ed00698ae5214 2000001) =
    (false, true, true, false) := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第八条　邮政企业撤销提供邮政普遍服务的邮政营业场所，应当向市邮政管理部门提出申请；市邮政管理部门在收到申请之日起二十日内作出批准或者不予批准的决定。经批准的，邮政企业应当自收到批准决定之日起三日内予以公告。
期限余量 · 「自收到批准决定之日起三日内」
-/
def left_ff808181971b86bf01979abcace43d40 := remaining .day 3
theorem rule_ff808181971b86bf01979abcace43d40 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf01979abcace43d40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181971b86bf01979abcace43d40 .day 2, left_ff808181971b86bf01979abcace43d40 .day 3, left_ff808181971b86bf01979abcace43d40 .day 4, left_ff808181971b86bf01979abcace43d40 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文
第四十九条　违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府有关主管部门责令限期改正或者停止施工，并按照下面标准予以罚款；涉嫌犯罪的，移送司法机关处理：
（一）建设单位在进行施工图设计时不将相关抗震设防要求提供给设计单位的，或者要求设计单位或者施工单位降低抗震设防标准设计、施工的，处二十万元以上五十万元以下罚款；
（二）工程勘察单位未按照工程建设强制性标准进行勘察、弄虚作假、提供虚假成果资料的，对建设工程地震安全性造成危害的，处十万元以上三十万元以下的罚款；
（三）设计单位不按照抗震设防要求进行抗震设计的，处十万元以上三十万元以下的罚款；
（四）施工单位不按照抗震设防设计标准和设计文件施工，降低抗震施工质量的，处工程合同价款百分之二以上百分之四以下的罚款；
（五）工程监理单位与建设单位或者施工单位串通，弄虚作假，降低抗震施工质量的，处五十万元以上一百万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff808181971b83ab01979abd17a36917 := inBand 20000000 50000000
theorem rule_ff808181971b83ab01979abd17a36917 (fen : Nat) :
    fine_ff808181971b83ab01979abd17a36917 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff808181971b83ab01979abd17a36917 19999999, fine_ff808181971b83ab01979abd17a36917 20000000, fine_ff808181971b83ab01979abd17a36917 50000000, fine_ff808181971b83ab01979abd17a36917 50000001) =
    (false, true, true, false) := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文
第三十五条　违反本条例规定，企业事业单位迟报、谎报、瞒报、漏报饮用水水源污染事故造成影响的，由生态环境主管部门责令改正，处一万元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181971b83ab01979abbfde36903 := inBand 1000000 3000000
theorem rule_ff808181971b83ab01979abbfde36903 (fen : Nat) :
    fine_ff808181971b83ab01979abbfde36903 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181971b83ab01979abbfde36903 999999, fine_ff808181971b83ab01979abbfde36903 1000000, fine_ff808181971b83ab01979abbfde36903 3000000, fine_ff808181971b83ab01979abbfde36903 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
