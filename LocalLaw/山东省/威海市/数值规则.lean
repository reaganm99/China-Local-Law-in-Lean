import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第二十一条　公共停车场和经营性道路停车泊位投入使用后一个月内，经营者或者管理者应当到公安机关交通管理部门备案。
公共停车场备案应当提供下列材料：
（一）经营者或者管理者的基本信息：姓名或者名称、居民身份证号码或者社会机构代码、联系方式；
（二）停车场的基本信息：位置、面积、泊位类型、泊位数量；
（三）停车场的平面示意图和彩色纸质照片；
（四）车辆停放和服务、安全保障措施、设施维护保养责任等管理制度和突发事件应急预案。
经营性道路停车泊位备案应当提供下列材料：
（一）经营者或者管理者的基本信息：企业名称、社会机构代码、联系方式；
（二）道路停车泊位的基本信息：位置、泊位类型、泊位数量；
（三）道路停车泊位的平面示意图和彩色纸质照片；
（四）有权进行经营的证明材料。
变更备案事项内容的，经营者或者管理者应当自变更之日起十个工作日内向原备案机关进行变更备案。变更备案事项为公共停车场和经营性道路停车泊位经营或者管理主体的，应当提供双方签署的变更协议书或者其他有效证件。
备案材料不齐全或者不符合法定形式的，备案机关应当一次性告知需要补正的有关材料。申请备案人未按照要求进行补正的，不予备案。
期限余量 · 「自变更之日起十个工作日内」
-/
def left_ff8081817e00906b017e0a58e85a25cd := remaining .workday 10
theorem rule_ff8081817e00906b017e0a58e85a25cd (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0a58e85a25cd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817e00906b017e0a58e85a25cd .workday 9, left_ff8081817e00906b017e0a58e85a25cd .workday 10, left_ff8081817e00906b017e0a58e85a25cd .workday 11, left_ff8081817e00906b017e0a58e85a25cd .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文
第三十九条　违反本条例第十四条第二款规定，有关单位和个人未经森林防火检查进入林区的，由刘公岛管理机构责令改正，对单位处五千元以上二万元以下罚款，对个人处三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def fine_ff8081819ff54ab801a0240529035fa3 := inBand 30000 300000
theorem rule_ff8081819ff54ab801a0240529035fa3 (fen : Nat) :
    fine_ff8081819ff54ab801a0240529035fa3 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a0240529035fa3 29999, fine_ff8081819ff54ab801a0240529035fa3 30000, fine_ff8081819ff54ab801a0240529035fa3 300000, fine_ff8081819ff54ab801a0240529035fa3 300001) =
    (false, true, true, false) := by decide

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文
第十二条　产生危险废物的企业事业单位应当建立危险废物管理台账，载明危险废物的类别、来源、数量、特性和其他相关事项，并明确具体经办人员和负责人员。危险废物管理台账应当至少保存五年。产生危险废物的企业事业单位因吊销、注销等原因终止的，应当将未过保存期限的管理台账依法移交给所在地生态环境部门保存。
危险废物管理的具体经办人员和负责人员应当接受相应的专业知识培训。
违反第一款规定，未建立、保存危险废物管理台账并如实记录的，由生态环境主管部门责令限期改正，没收违法所得，并处五万元以上二十万元以下罚款，拒不改正的，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a02406928c68ed := inBand 20000000 100000000
theorem rule_ff8081819ff541ea01a02406928c68ed (fen : Nat) :
    fine_ff8081819ff541ea01a02406928c68ed fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a02406928c68ed 19999999, fine_ff8081819ff541ea01a02406928c68ed 20000000, fine_ff8081819ff541ea01a02406928c68ed 100000000, fine_ff8081819ff541ea01a02406928c68ed 100000001) =
    (false, true, true, false) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文
第四十二条　违反本条例规定，擅自拆除、移动、遮挡保护标志的，由城乡供水主管部门责令停止违法行为，限期恢复原状，处一千元以上一万元以下罚款。
违反本条例规定，掩埋、圈占、占压或者擅自启闭城乡供水设施的，由城乡供水主管部门责令停止违法行为，限期恢复原状，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818c24e05b018cafb2f26b3153 := inBand 1000000 5000000
theorem rule_ff8081818c24e05b018cafb2f26b3153 (fen : Nat) :
    fine_ff8081818c24e05b018cafb2f26b3153 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818c24e05b018cafb2f26b3153 999999, fine_ff8081818c24e05b018cafb2f26b3153 1000000, fine_ff8081818c24e05b018cafb2f26b3153 5000000, fine_ff8081818c24e05b018cafb2f26b3153 5000001) =
    (false, true, true, false) := by decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文
第十五条　城市风貌保护行政主管部门对尚未列入城市风貌保护名录但是可能具有保护价值的项目，面临被拆除、损毁、破坏等风险的，应当立即制止，并对项目采取应急性保护措施。相关单位或者个人收到制止通知后应当立即停止相关行为。
城市风貌保护行政主管部门应当自制止通知发出后七日内作出处理决定。
期限余量 · 「七日内」
-/
def left_ff8081819ff541ea01a0240333d868c5 := remaining .day 7
theorem rule_ff8081819ff541ea01a0240333d868c5 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0240333d868c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff541ea01a0240333d868c5 .day 6, left_ff8081819ff541ea01a0240333d868c5 .day 7, left_ff8081819ff541ea01a0240333d868c5 .day 8, left_ff8081819ff541ea01a0240333d868c5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《威海市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
原文
第六条　禁止遮挡、破坏、擅自改装车载运营设施设备。
禁止在客运出租汽车上设置影响安全驾驶、破坏车容车貌、覆盖车载运营设施设备的广告以及其他物品。
违反前两款规定的，由交通运输主管部门责令改正，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff80818189b5beeb0189fca79ed3435e := inBand 20000 50000
theorem rule_ff80818189b5beeb0189fca79ed3435e (fen : Nat) :
    fine_ff80818189b5beeb0189fca79ed3435e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818189b5beeb0189fca79ed3435e 19999, fine_ff80818189b5beeb0189fca79ed3435e 20000, fine_ff80818189b5beeb0189fca79ed3435e 50000, fine_ff80818189b5beeb0189fca79ed3435e 50001) =
    (false, true, true, false) := by decide

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文
第五十九条　开发建设单位未将新建生活区配套建设的社区居家养老服务用房与住宅同步交付使用的，由县级以上人民政府民政部门责令限期交付使用；逾期仍不交付的，处二十万元以上五十万元以下罚款，同时责令改正违法行为。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8080816fbc57c10170763fd345023a := inBand 20000000 50000000
theorem rule_ff8080816fbc57c10170763fd345023a (fen : Nat) :
    fine_ff8080816fbc57c10170763fd345023a fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8080816fbc57c10170763fd345023a 19999999, fine_ff8080816fbc57c10170763fd345023a 20000000, fine_ff8080816fbc57c10170763fd345023a 50000000, fine_ff8080816fbc57c10170763fd345023a 50000001) =
    (false, true, true, false) := by decide

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文
第三十一条　违反本条例第十九条第二款规定，山体保护责任主体不制止或者报告破坏山体行为的，由自然资源行政主管部门处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808175265dd40176b7ef611f3bea := inBand 200000 1000000
theorem rule_ff80808175265dd40176b7ef611f3bea (fen : Nat) :
    fine_ff80808175265dd40176b7ef611f3bea fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808175265dd40176b7ef611f3bea 199999, fine_ff80808175265dd40176b7ef611f3bea 200000, fine_ff80808175265dd40176b7ef611f3bea 1000000, fine_ff80808175265dd40176b7ef611f3bea 1000001) =
    (false, true, true, false) := by decide

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文
第十一条　公民应当爱护公共环境，自觉遵守下列规定：
（一）不随地吐痰、便溺，不乱扔垃圾、乱倒污水；
（二）不在禁止的时间和区域燃放烟花爆竹，不在室内公共场所和其他禁止吸烟的场所吸烟；
（三）不在露天焚烧秸秆、垃圾和其他废弃物，不在禁止的区域露天烧烤；
（四）不在公园、道路及其两侧等公共场所和居民小区抛撒冥纸，焚烧冥纸、逝者遗物和其他丧葬祭奠物品；
（五）不在建筑物、构筑物的外墙、楼道、电梯和树木、户外管线以及其他户外设施上非法张贴、涂写、刻画和挂置宣传物品;
（六）不在临街建筑物的阳台、窗外等空间堆放、吊挂有碍市容的物品，禁止从建筑物、构筑物向外抛掷物品；
（七）不在批准的时间和场地以外摆摊设点，不擅自占用道路；
（八）集贸市场、便民网点和流动摊位商户保持摊位周边清洁；
（九）文明如厕，不在公共厕所墙壁和其他设施上涂写、刻画不文明语言、图案；
（十）其他公共环境卫生管理规定和文明行为规范。
违反本条第一款第一项规定的，公共场所管理人员、文明行为协管员（监督员）应当进行劝阻；经劝阻后仍不改正的，应当告知城市管理执法部门予以处理。城市管理执法部门应当对违法行为人进行批评教育，责令其清除污染物；拒不改正的，处二百元以下罚款。
违反本条第一款第四项规定，在公园、道路及其两侧等公共场所抛撒冥纸，焚烧冥纸、逝者遗物和其他丧葬祭奠物品的，公共场所管理人员、文明行为协管员（监督员）应当进行劝阻；经劝阻后仍不改正的，应当告知城市管理执法部门予以处理。城市管理执法部门应当对违法行为人进行批评教育，责令停止违法行为，收回抛撒物，并将污染场地清理干净；拒不改正的，对抛撒冥纸的，处五十元以上二百元以下罚款，对焚烧冥纸、逝者遗物和其他丧葬祭奠物品的，处一千元以上二千元以下罚款。
违反本条第一款第六项规定，从建筑物、构筑物向外抛掷物品的，公共场所管理人员、物业管理人员、文明行为协管员（监督员）应当进行劝阻；经劝阻后仍不改正的，应当告知城市管理执法部门予以处理。城市管理执法部门应当对违法行为人进行批评教育，责令停止违法行为，处五十元以上二百元以下罚款；情节严重的，处二百元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_2c90e5ba65c68cf70166c7dc6cc50bed := inBand 100000 200000
theorem rule_2c90e5ba65c68cf70166c7dc6cc50bed (fen : Nat) :
    fine_2c90e5ba65c68cf70166c7dc6cc50bed fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_2c90e5ba65c68cf70166c7dc6cc50bed 99999, fine_2c90e5ba65c68cf70166c7dc6cc50bed 100000, fine_2c90e5ba65c68cf70166c7dc6cc50bed 200000, fine_2c90e5ba65c68cf70166c7dc6cc50bed 200001) =
    (false, true, true, false) := by decide

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文
第四十一条　违反本条例规定，文登西洋参生产经营者在种植过程中使用国家禁用的农业投入品或者其他有毒有害物质，尚不构成犯罪的，由农业农村主管部门责令停止生产经营，追回已经销售的文登西洋参，对违法生产经营的文登西洋参进行无害化处理或者予以监督销毁，没收违法所得，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的文登西洋参货值金额不足一万元的，并处十万元以上十五万元以下的罚款，货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对种植户，并处一千元以上一万元以下的罚款。情节严重的，依照《中华人民共和国农产品质量安全法》的有关规定予以处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819c46fdc3019c548600c55486 := inBand 100000 1000000
theorem rule_ff8081819c46fdc3019c548600c55486 (fen : Nat) :
    fine_ff8081819c46fdc3019c548600c55486 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819c46fdc3019c548600c55486 99999, fine_ff8081819c46fdc3019c548600c55486 100000, fine_ff8081819c46fdc3019c548600c55486 1000000, fine_ff8081819c46fdc3019c548600c55486 1000001) =
    (false, true, true, false) := by decide

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文
第二十八条　违反本规定第十六条，森林、林木、林地的经营单位或者个人未履行森林防火责任的，由林业主管部门责令改正，对个人处五百元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f12760193f7a69306605b := inBand 1000000 5000000
theorem rule_ff808181927f12760193f7a69306605b (fen : Nat) :
    fine_ff808181927f12760193f7a69306605b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f12760193f7a69306605b 999999, fine_ff808181927f12760193f7a69306605b 1000000, fine_ff808181927f12760193f7a69306605b 5000000, fine_ff808181927f12760193f7a69306605b 5000001) =
    (false, true, true, false) := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文
第三十八条　违反本条例规定，未经使用登记机关同意，气瓶充装单位为本单位登记以外的气瓶提供充装服务的，由市场监督管理主管部门责令改正，处二万元以上二十万元以下罚款；情节严重的，吊销充装许可证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff808181862ee2eb018635325f8b26d3 := inBand 2000000 20000000
theorem rule_ff808181862ee2eb018635325f8b26d3 (fen : Nat) :
    fine_ff808181862ee2eb018635325f8b26d3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181862ee2eb018635325f8b26d3 1999999, fine_ff808181862ee2eb018635325f8b26d3 2000000, fine_ff808181862ee2eb018635325f8b26d3 20000000, fine_ff808181862ee2eb018635325f8b26d3 20000001) =
    (false, true, true, false) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十七条　违反本条例第二十四条第一款的规定，在锚地、交通管制区、安全作业区等水域从事养殖、捕捞等活动的，由海事管理机构责令改正；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081818b6b8423018b6f63be180de0 := inBand 3000000 10000000
theorem rule_ff8081818b6b8423018b6f63be180de0 (fen : Nat) :
    fine_ff8081818b6b8423018b6f63be180de0 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818b6b8423018b6f63be180de0 2999999, fine_ff8081818b6b8423018b6f63be180de0 3000000, fine_ff8081818b6b8423018b6f63be180de0 10000000, fine_ff8081818b6b8423018b6f63be180de0 10000001) =
    (false, true, true, false) := by decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文
第三十九条　违反本条例第二十七条第二款规定，未在规定区域内从事经营性活动的，由城市管理行政执法部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a024047df768ce := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a024047df768ce (fen : Nat) :
    fine_ff8081819ff541ea01a024047df768ce fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a024047df768ce 199999, fine_ff8081819ff541ea01a024047df768ce 200000, fine_ff8081819ff541ea01a024047df768ce 2000000, fine_ff8081819ff541ea01a024047df768ce 2000001) =
    (false, true, true, false) := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文
第二十八条　违反本条例第二十一条第一项、第三项规定，未保持人员值守瞭望，或者未建立临时登乘人员登离台账的，由渔业行政主管部门责令改正；拒不改正的，对其所有人或者经营人处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081817f245c9f017f24d725a00a6b := inBand 500000 1000000
theorem rule_ff8081817f245c9f017f24d725a00a6b (fen : Nat) :
    fine_ff8081817f245c9f017f24d725a00a6b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081817f245c9f017f24d725a00a6b 499999, fine_ff8081817f245c9f017f24d725a00a6b 500000, fine_ff8081817f245c9f017f24d725a00a6b 1000000, fine_ff8081817f245c9f017f24d725a00a6b 1000001) =
    (false, true, true, false) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第八十条　违反本条例第三十五条第一款规定，安装空调室外机等外置设施设备妨碍他人正常生活的，由城市建设管理主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808175265dd401758bd453b653fb := inBand 200000 1000000
theorem rule_ff80808175265dd401758bd453b653fb (fen : Nat) :
    fine_ff80808175265dd401758bd453b653fb fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808175265dd401758bd453b653fb 199999, fine_ff80808175265dd401758bd453b653fb 200000, fine_ff80808175265dd401758bd453b653fb 1000000, fine_ff80808175265dd401758bd453b653fb 1000001) =
    (false, true, true, false) := by decide

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文
第四十八条　违反本条例第十七条规定，侵占、损毁、擅自移动用水计量设施，或者干扰用水计量的，由水行政、住房城乡建设主管部门依照职责责令停止违法行为，限期采取补救措施，处一万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80818199e72d6e019a10452e5453ce := inBand 1000000 10000000
theorem rule_ff80818199e72d6e019a10452e5453ce (fen : Nat) :
    fine_ff80818199e72d6e019a10452e5453ce fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818199e72d6e019a10452e5453ce 999999, fine_ff80818199e72d6e019a10452e5453ce 1000000, fine_ff80818199e72d6e019a10452e5453ce 10000000, fine_ff80818199e72d6e019a10452e5453ce 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
