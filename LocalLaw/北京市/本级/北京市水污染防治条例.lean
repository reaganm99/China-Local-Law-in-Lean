import Std

/- 《北京市水污染防治条例》
国家库镜像公布日 2019-11-27，施行日 2019-11-27
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市水污染防治条例»

/- 原文 · 第七十九条
第七十九条　违反本条例规定，有下列行为之一的，由区级以上人民政府生态环境部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的；
（二）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的。
-/

/-- 1 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount79 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset79 (fen : Nat) :
    (amount79 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  all_goals simp only [amount79, decide_eq_true_eq] <;> omega

example : (amount79 1 9999999, amount79 1 10000000, amount79 1 100000000, amount79 1 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十条
第八十条　违反本条例规定，装载有毒污染物的车辆驶入地表饮用水水源保护区的，由公安机关交通管理部门责令改正，并依法处理。
在地表饮用水水源保护区组织水上旅游或者其他可能污染饮用水水源活动的，以及在地表饮用水水源保护区和准保护区内从事网箱养殖的，由所在地区生态环境部门或者水务部门按照职责分工责令停止违法行为，并处二万元以上十万元以下的罚款。个人在地表饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由所在地区生态环境部门或者水务部门按照职责分工责令停止违法行为，并可以处五百元以下的罚款。
-/

/-- 1 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount80 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset80 (fen : Nat) :
    (amount80 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount80, decide_eq_true_eq] <;> omega

example : (amount80 1 1999999, amount80 1 2000000, amount80 1 10000000, amount80 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十一条
第八十一条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令限期改正，并处一万元以上十万元以下的罚款：
（一）在地下饮用水水源保护区或者准保护区内堆放和贮存易溶、含有毒污染物的废弃物；
（二）在地下饮用水水源保护区内堆放垃圾、粪便及其他可能污染地下饮用水水源的固体废弃物；
（三）在地下饮用水水源保护区内新建贮存液体化学原料、油类或者其他含有毒污染物物质的地下工程设施。
-/

/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount81 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset81 (fen : Nat) :
    (amount81 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount81, decide_eq_true_eq] <;> omega

example : (amount81 1 999999, amount81 1 1000000, amount81 1 10000000, amount81 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十二条
第八十二条　有关排污单位违反本条例规定，不执行市人民政府采取的更加严格的水污染防治措施，造成水环境污染的，由市或者区生态环境部门处一万元以上十万元以下的罚款；情节严重的，市或者区人民政府可以责令其停产、停业。
-/

/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount82 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset82 (fen : Nat) :
    (amount82 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount82, decide_eq_true_eq] <;> omega

example : (amount82 1 999999, amount82 1 1000000, amount82 1 10000000, amount82 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十三条
第八十三条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令停止违法行为，采取限期治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向水体排放油类、酸液、碱液；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下的；
（三）在水体清洗装贮过油类、有毒污染物的车辆或者容器的；
（四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在河流、湖泊、渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物的；
（五）向水体排放、倾倒放射性固体废物或者含高放射性和中放射性物质的废水的；
（六）违反国家有关规定或者标准，向水体排放含低放射性物质的废水、热废水或者含病原体的污水的；
（七）未采取防渗漏等措施，或者未建设地下水水质监测井进行监测的；
（八）加油站等的地下油罐未使用双层罐或者采取建造防渗池等其他有效措施，或者未进行防渗漏监测的；
（九）未按照规定采取防护性措施，或者利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水或者其他废弃物的；
（十）在砂石坑、窑坑、滩地等低洼地排放污水，倾倒、存贮垃圾、粪便及其他污染物，或者以漫流方式排放、倾倒污水的；
（十一）未将实验室、检验室、化验室废液按照国家和本市关于危险废物的有关规定单独收集，进行安全处置的。
有前款第（三）项、第（四）项、第（六）项、第（七）项、第（八）项、第（十）项、第（十一）项行为之一的，处二万元以上二十万元以下的罚款；有前款第（一）项、第（二）项、第（五）项、第（九）项行为之一的，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
-/

/-- 1 号「二万元以上二十万元以下的罚款」、2 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount83 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset83 (fen : Nat) :
    (amount83 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount83 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount83, decide_eq_true_eq] <;> omega

example : (amount83 1 1999999, amount83 1 2000000, amount83 1 20000000, amount83 1 20000001) =
    (false, true, true, false) := by decide
example : (amount83 2 9999999, amount83 2 10000000, amount83 2 100000000, amount83 2 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十四条
第八十四条　违反本条例规定，生产含磷洗涤用品的，由市或者区生态环境部门责令停止违法行为，并处一万元以上十万元以下的罚款；销售含磷洗涤用品的，由市或者区市场监督管理部门责令停止违法行为，并处一千元以上一万元以下的罚款。
-/

/-- 1 号「一万元以上十万元以下的罚款」、2 号「一千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount84 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset84 (fen : Nat) :
    (amount84 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount84 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount84, decide_eq_true_eq] <;> omega

example : (amount84 1 999999, amount84 1 1000000, amount84 1 10000000, amount84 1 10000001) =
    (false, true, true, false) := by decide
example : (amount84 2 99999, amount84 2 100000, amount84 2 1000000, amount84 2 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十五条
第八十五条　违反本条例规定，未按规定对排放的水污染物进行预处理的，由市或者区生态环境部门责令限期改正，并处一万元以上三万元以下的罚款。其中，未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的，由市或者区生态环境部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
-/

/-- 1 号「一万元以上三万元以下的罚款」、2 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount85 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset85 (fen : Nat) :
    (amount85 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount85 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount85, decide_eq_true_eq] <;> omega

example : (amount85 1 999999, amount85 1 1000000, amount85 1 3000000, amount85 1 3000001) =
    (false, true, true, false) := by decide
example : (amount85 2 9999999, amount85 2 10000000, amount85 2 100000000, amount85 2 100000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十六条
第八十六条　违反本条例规定，向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物的，由水务部门责令停止违法行为，对个人处一千元以上一万元以下的罚款；对单位处一万元以上十万元以下的罚款。
-/

/-- 1 号「一千元以上一万元以下的罚款」、2 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount86 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset86 (fen : Nat) :
    (amount86 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount86 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount86, decide_eq_true_eq] <;> omega

example : (amount86 1 99999, amount86 1 100000, amount86 1 1000000, amount86 1 1000001) =
    (false, true, true, false) := by decide
example : (amount86 2 999999, amount86 2 1000000, amount86 2 10000000, amount86 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十七条
第八十七条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令停止违法行为，消除污染，并处一万元以上十万元以下的罚款：
（一）用倾倒、堆放、直接填埋的方式对污泥进行处置；
（二）未按照规划确定配套的污泥处理工艺、措施，或者污泥处置设施未正常运行。
-/

/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount87 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset87 (fen : Nat) :
    (amount87 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount87, decide_eq_true_eq] <;> omega

example : (amount87 1 999999, amount87 1 1000000, amount87 1 10000000, amount87 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十八条
第八十八条　违反本条例规定，规模化畜禽养殖企业未采取有效措施，致使畜禽养殖废水、粪污渗漏、溢流、散落对环境造成污染的，由市或者区生态环境部门责令停止违法行为，并处一千元以上一万元以下的罚款。
-/

/-- 1 号「一千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount88 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset88 (fen : Nat) :
    (amount88 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount88, decide_eq_true_eq] <;> omega

example : (amount88 1 99999, amount88 1 100000, amount88 1 1000000, amount88 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十九条
第八十九条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令改正；情节严重的，处二万元以上十万元以下的罚款：
（一）企业事业单位和其他生产经营者未按照规定制定水污染事故的应急方案；
（二）企业事业单位和其他生产经营者未按照规定建立事故状态下的水污染防治设施、储备相应的应急救援物资；
（三）水污染事故发生后，造成事故的单位和个人未及时采取有关应急措施，做好事故的事后处置和事后恢复工作。
-/

/-- 1 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount89 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset89 (fen : Nat) :
    (amount89 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount89, decide_eq_true_eq] <;> omega

example : (amount89 1 1999999, amount89 1 2000000, amount89 1 10000000, amount89 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第九十一条
第九十一条　违反本条例规定，使用地下水或者自来水作为城市景观水体补水的，由市或者区水务部门责令停止违法行为，并处一万元以上三万元以下的罚款。
-/

/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount91 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset91 (fen : Nat) :
    (amount91 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount91, decide_eq_true_eq] <;> omega

example : (amount91 1 999999, amount91 1 1000000, amount91 1 3000000, amount91 1 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市水污染防治条例»


/- 《北京市水污染防治条例》
北京市人民代表大会常务委员会 · 索引公布日 2019-11-27，施行日 2019-11-27
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
-/

namespace LocalLaw.«北京市».«本级».«北京市水污染防治条例».Extra17

/- 原文
第十七条　对未完成区域重点水污染物排放总量控制指标或者水环境质量考核指标的区，生态环境部门应当暂停审批该区行政区域内新增水污染物排放总量的建设项目的环境影响评价文件，发展改革、规划和自然资源等项目审批部门不得批准其建设，建设单位不得开工建设。
对未完成流域重点水污染物排放总量控制指标的区，生态环境部门应当暂停审批该区未达标流域内新增水污染物排放总量的建设项目的环境影响评价文件，发展改革、规划和自然资源等项目审批部门不得批准其建设，建设单位不得开工建设。
-/

/- 水污染指标未达标时项目审批限制。全区未达指标适用全区范围，流域指标未达适用所在未达标流域范围，均限制新增总排放项目 -/
def waterProjectApprovalSuspension (newWaterPollutantIncrease inDistrict districtEmissionTargetMissed districtWaterQualityTargetMissed inAffectedBasinOfDistrict basinEmissionTargetMissed : Bool) : Bool :=
  newWaterPollutantIncrease && ((inDistrict && (districtEmissionTargetMissed || districtWaterQualityTargetMissed)) || (inAffectedBasinOfDistrict && basinEmissionTargetMissed))

theorem waterProjectApprovalSuspensionBoundary :
    waterProjectApprovalSuspension true true true true true true = true ∧ waterProjectApprovalSuspension false true true true true true = false := by decide

example : waterProjectApprovalSuspension true true true true true true = true := by decide
example : waterProjectApprovalSuspension false true true true true true = false := by decide

/- 原文
第二十九条　禁止向水体排放、倾倒放射性固体废物或者含高放射性和中放射性物质的废水。
向水体排放含低放射性物质废水的，应当符合有关放射性污染防治的规定和标准。
-/

/- 放射性废物排放禁止和依法合规。向水体排放倾倒列明固体或中高放废水禁止，低放废水排放须符合规定标准 -/
def waterRadioactiveWasteRestrictions (dischargeOrDumpIntoWater radioactiveSolidWaste mediumHighWastewater lowLevelWastewater meetsApplicableRequirements : Bool) : Bool :=
  dischargeOrDumpIntoWater && (radioactiveSolidWaste || mediumHighWastewater || (lowLevelWastewater && !meetsApplicableRequirements))

theorem waterRadioactiveWasteRestrictionsBoundary :
    waterRadioactiveWasteRestrictions true true true true true = true ∧ waterRadioactiveWasteRestrictions false true true true true = false := by decide

example : waterRadioactiveWasteRestrictions true true true true true = true := by decide
example : waterRadioactiveWasteRestrictions false true true true true = false := by decide

/- 原文
第五十一条　本市鼓励种植业通过推行测土配方施肥、病虫害生物防治等措施，提高肥料使用效率，合理使用有机肥和化肥，减少化学农药施用量，防止污染水环境。
-/

/- 种植业的节肥减药倡导。鼓励种植业提高肥料效率和合理使用肥料、减少化学农药用量以防止水污染 -/
def cropWaterProtectionEncouragement (cropProduction improvesFertilizerEfficiency reasonableFertilizerUse reducesChemicalPesticideUse : Bool) : Bool :=
  cropProduction && improvesFertilizerEfficiency && reasonableFertilizerUse && reducesChemicalPesticideUse

theorem cropWaterProtectionEncouragementBoundary :
    cropWaterProtectionEncouragement true true true true = true ∧ cropWaterProtectionEncouragement true true true false = false := by decide

example : cropWaterProtectionEncouragement true true true true = true := by decide
example : cropWaterProtectionEncouragement true true true false = false := by decide

/- 原文
第七十六条　本市开展再生水利用的风险研究，建立再生水利用的监测和预警系统。
-/

/- 再生水利用风险研究和监测预警。市开展再生水利用风险研究并建立利用监测预警制度 -/
def reclaimedWaterRiskGovernance (municipalGovernment reclaimedWaterUse riskResearch monitoringAndWarning : Bool) : Bool :=
  municipalGovernment && reclaimedWaterUse && riskResearch && monitoringAndWarning

theorem reclaimedWaterRiskGovernanceBoundary :
    reclaimedWaterRiskGovernance true true true true = true ∧ reclaimedWaterRiskGovernance true true true false = false := by decide

example : reclaimedWaterRiskGovernance true true true true = true := by decide
example : reclaimedWaterRiskGovernance true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市水污染防治条例».Extra17
