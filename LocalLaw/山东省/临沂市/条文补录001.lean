import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文
第四十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_40881c0ebe39_47 := reached 20240101
theorem rule_40881c0ebe39_47 (d : Nat) (h : check_40881c0ebe39_47 d) (later : Nat) (le : d ≤ later) :
    check_40881c0ebe39_47 later := reached_later h le
example : ¬ check_40881c0ebe39_47 20231231 ∧ check_40881c0ebe39_47 20240101 := by
  unfold check_40881c0ebe39_47 reached
  decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文
第十四条　市、县（区）人民政府应当优化市场主体登记办理流程，实行市场主体登记、公章刻制、涉税业务办理、社保登记、住房公积金缴存登记等一网通办、一窗通取。除依法需要实质审查、前置许可或者涉及金融许可外，企业开办手续应当在一个工作日内办结。
市、县（区）人民政府及其有关部门应当推进“证照分离”改革。除法律、行政法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件。
实施住所（经营场所）登记申报承诺制改革，推行“一址多照”“一照多址”改革。在直播电商等领域探索推行集群注册制改革。
一个行业涉及多个许可证的，可以按照国家和省有关规定整合为行业综合许可证。市场主体需要单项许可证的，有关部门应当予以提供。
工作日数余量 · 「一个工作日内」
-/
def check_4042fff46363_14 := remaining .workday 1
theorem rule_4042fff46363_14 (used : Nat) :
    (∃ r : Int, check_4042fff46363_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_4042fff46363_14 .workday 0, check_4042fff46363_14 .workday 1, check_4042fff46363_14 .workday 2, check_4042fff46363_14 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文
第三十八条　市、县（区）人民政府有关部门应当编制证明事项清单，并向社会公布。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单更新。
对通过法定证照、法定文书、书面告知承诺、政府部门内部核查和部门间核查、网络核验、合同凭证等能够办理，或者能够被其他材料涵盖、替代，以及开具单位无法调查核实的，不得设定证明事项。
政府部门、公用企业事业单位和服务机构不得索要清单以外的证明。
工作日数余量 · 「七个工作日内」
-/
def check_4042fff46363_38 := remaining .workday 7
theorem rule_4042fff46363_38 (used : Nat) :
    (∃ r : Int, check_4042fff46363_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_4042fff46363_38 .workday 6, check_4042fff46363_38 .workday 7, check_4042fff46363_38 .workday 8, check_4042fff46363_38 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文
第四十条　违反本条例规定，用户有妨碍供热设施正常运行行为的，由供热主管部门责令限期改正，逾期不改正的，对单位用户可以处一万元以上五万元以下罚款，对个人用户可以处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。盗窃热能等构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_48a761f06ac4_40 := inBand 1000000 5000000
theorem rule_48a761f06ac4_40 (fen : Nat) :
    check_48a761f06ac4_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_48a761f06ac4_40 999999, check_48a761f06ac4_40 1000000, check_48a761f06ac4_40 5000000, check_48a761f06ac4_40 5000001) =
    (false, true, true, false) := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文
第四十一条　违反本条例规定，危害供热设施安全的，由供热主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处三万元以上十万元以下罚款，对个人处五千元以下罚款；造成损失的，依法承担赔偿责任。盗窃、损毁供热设施等构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_48a761f06ac4_41 := inBand 3000000 10000000
theorem rule_48a761f06ac4_41 (fen : Nat) :
    check_48a761f06ac4_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_48a761f06ac4_41 2999999, check_48a761f06ac4_41 3000000, check_48a761f06ac4_41 10000000, check_48a761f06ac4_41 10000001) =
    (false, true, true, false) := by decide

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文
第五十九条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_a2182ab675fe_59 := reached 20210701
theorem rule_a2182ab675fe_59 (d : Nat) (h : check_a2182ab675fe_59 d) (later : Nat) (le : d ≤ later) :
    check_a2182ab675fe_59 later := reached_later h le
example : ¬ check_a2182ab675fe_59 20210630 ∧ check_a2182ab675fe_59 20210701 := by
  unfold check_a2182ab675fe_59 reached
  decide

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文
第七十二条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_dfa819ccc36d_72 := reached 20220501
theorem rule_dfa819ccc36d_72 (d : Nat) (h : check_dfa819ccc36d_72 d) (later : Nat) (le : d ≤ later) :
    check_dfa819ccc36d_72 later := reached_later h le
example : ¬ check_dfa819ccc36d_72 20220430 ∧ check_dfa819ccc36d_72 20220501 := by
  unfold check_dfa819ccc36d_72 reached
  decide

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文
第四条　经营者发行预付卡的，应当自首次发行之日起三十日内，将其注册信息、经营场所自有或者租赁、租期等信息向预付卡监督管理部门书面报告。
本规定施行前已经发行预付卡的经营者，应当自本规定施行之日起九十日内，向预付卡监督管理部门书面报告相关信息。
书面报告的具体办法由市预付卡监督管理部门制定，报市人民政府批准后向社会公布。
日数余量 · 「自首次发行之日起三十日内」
-/
def check_dc396c7c52fb_4 := remaining .day 30
theorem rule_dc396c7c52fb_4 (used : Nat) :
    (∃ r : Int, check_dc396c7c52fb_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_dc396c7c52fb_4 .day 29, check_dc396c7c52fb_4 .day 30, check_dc396c7c52fb_4 .day 31, check_dc396c7c52fb_4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文
第十四条　经营者违反本规定第六条规定，未在经营场所显著位置公示相关内容的，由预付卡监督管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
经营者在经营过程中有非法吸收公众存款、集资诈骗、洗钱、挪用资金等情形的，由公安机关等部门依法处理，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_dc396c7c52fb_14 := inBand 100000 500000
theorem rule_dc396c7c52fb_14 (fen : Nat) :
    check_dc396c7c52fb_14 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_dc396c7c52fb_14 99999, check_dc396c7c52fb_14 100000, check_dc396c7c52fb_14 500000, check_dc396c7c52fb_14 500001) =
    (false, true, true, false) := by decide

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文
第十五条　本规定自2025年5月1日起施行。
施行日 · 「本规定自2025年5月1日起施行。」
-/
def check_dc396c7c52fb_15 := reached 20250501
theorem rule_dc396c7c52fb_15 (d : Nat) (h : check_dc396c7c52fb_15 d) (later : Nat) (le : d ≤ later) :
    check_dc396c7c52fb_15 later := reached_later h le
example : ¬ check_dc396c7c52fb_15 20250430 ∧ check_dc396c7c52fb_15 20250501 := by
  unfold check_dc396c7c52fb_15 reached
  decide

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文
第二十四条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取论证会、听证会等方式征求专家和公众的意见。公告时间不得少于三十日。
公告期间收集的公众意见，组织编制机关应当按照有关规定处理。
城乡规划经依法批准后，应当在三十日内向社会公布，法律、法规规定不得公布的内容除外。
日数余量 · 「三十日内」
-/
def check_d85671a16a8c_24 := remaining .day 30
theorem rule_d85671a16a8c_24 (used : Nat) :
    (∃ r : Int, check_d85671a16a8c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d85671a16a8c_24 .day 29, check_d85671a16a8c_24 .day 30, check_d85671a16a8c_24 .day 31, check_d85671a16a8c_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十三条　违反本条例第十二条第二项的规定，城镇容貌和环境卫生责任区的责任人不履行清扫保洁义务的，由城镇容貌和环境卫生主管部门责令改正、采取补救措施，可以处警告或者处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_0321c164980a_43 := inBand 5000 20000
theorem rule_0321c164980a_43 (fen : Nat) :
    check_0321c164980a_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_0321c164980a_43 4999, check_0321c164980a_43 5000, check_0321c164980a_43 20000, check_0321c164980a_43 20001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十四条　违反本条例规定，在城镇道路两侧建（构）筑物的顶部、露天平台、阳台外、窗外、外走廊等堆放、吊挂、晾晒物品，有碍城镇容貌的，由城镇容貌和环境卫生主管部门责令限期改正；逾期不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_0321c164980a_44 := inBand 5000 20000
theorem rule_0321c164980a_44 (fen : Nat) :
    check_0321c164980a_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_0321c164980a_44 4999, check_0321c164980a_44 5000, check_0321c164980a_44 20000, check_0321c164980a_44 20001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十五条　违反本条例规定，电力、有线电视、通信等各类管线、杆体、箱体的设置不符合城镇容貌标准的，或者因线路改造废弃的管线、杆体、箱体等设施未在规定时间内拆除并清理完毕的，由城镇容貌和环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_0321c164980a_45 := inBand 100000 500000
theorem rule_0321c164980a_45 (fen : Nat) :
    check_0321c164980a_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0321c164980a_45 99999, check_0321c164980a_45 100000, check_0321c164980a_45 500000, check_0321c164980a_45 500001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十六条　违反本条例规定，在城镇道路上设置隔离桩、地锁或者放置其他障碍物圈占道路、阻碍正常通行的，由公安机关交通管理部门依法处理；在城镇道路两侧的公共场地设置隔离桩、地锁或者放置其他障碍物的，由城镇容貌和环境卫生主管部门责令限期改正，逾期不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0321c164980a_46 := inBand 20000 100000
theorem rule_0321c164980a_46 (fen : Nat) :
    check_0321c164980a_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0321c164980a_46 19999, check_0321c164980a_46 20000, check_0321c164980a_46 100000, check_0321c164980a_46 100001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十七条　违反本条例规定，未按照审批的位置、规格、材质、期限等设置大型户外广告的，由城镇容貌和环境卫生主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0321c164980a_47 := inBand 200000 2000000
theorem rule_0321c164980a_47 (fen : Nat) :
    check_0321c164980a_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0321c164980a_47 199999, check_0321c164980a_47 200000, check_0321c164980a_47 2000000, check_0321c164980a_47 2000001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十八条　违反本条例规定，在城镇中设置中小型户外广告、门店招牌，不符合户外广告设置规划和管理规定的，由城镇容貌和环境卫生主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_0321c164980a_48 := inBand 50000 200000
theorem rule_0321c164980a_48 (fen : Nat) :
    check_0321c164980a_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0321c164980a_48 49999, check_0321c164980a_48 50000, check_0321c164980a_48 200000, check_0321c164980a_48 200001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第四十九条　违反本条例规定，在城镇建（构）筑物、公共设施、路面、立杆、树木等处非法张贴、悬挂、涂写、刻画的，由城镇容貌和环境卫生主管部门责令限期改正，可以处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0321c164980a_49 := inBand 20000 100000
theorem rule_0321c164980a_49 (fen : Nat) :
    check_0321c164980a_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0321c164980a_49 19999, check_0321c164980a_49 20000, check_0321c164980a_49 100000, check_0321c164980a_49 100001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第五十条　违反本条例规定，从事城镇临街树木、花卉、草坪栽培或者修剪等施工作业，施工或者养护单位未及时清除施工作业产生的渣土、枝叶等废弃物的，由城镇容貌和环境卫生主管部门责令限期改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_0321c164980a_50 := inBand 50000 200000
theorem rule_0321c164980a_50 (fen : Nat) :
    check_0321c164980a_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0321c164980a_50 49999, check_0321c164980a_50 50000, check_0321c164980a_50 200000, check_0321c164980a_50 200001) =
    (false, true, true, false) := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第五十二条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_0321c164980a_52 := reached 20210501
theorem rule_0321c164980a_52 (d : Nat) (h : check_0321c164980a_52 d) (later : Nat) (le : d ≤ later) :
    check_0321c164980a_52 later := reached_later h le
example : ¬ check_0321c164980a_52 20210430 ∧ check_0321c164980a_52 20210501 := by
  unfold check_0321c164980a_52 reached
  decide

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文
第五十五条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_5697bfb4a235_55 := reached 20221001
theorem rule_5697bfb4a235_55 (d : Nat) (h : check_5697bfb4a235_55 d) (later : Nat) (le : d ≤ later) :
    check_5697bfb4a235_55 later := reached_later h le
example : ¬ check_5697bfb4a235_55 20220930 ∧ check_5697bfb4a235_55 20221001 := by
  unfold check_5697bfb4a235_55 reached
  decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第四十五条　违反本条例规定，在城市、县城、镇规划区内的学校、医院、广场等公共场所散发商业广告、宣传品的，由城市管理主管部门责令停止违法行为，没收商业广告、宣传品，并对散发人处二十元以上五十元以下罚款，对发布人处一千元以上一万元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_73eaa93fea6d_45 := inBand 2000 5000
theorem rule_73eaa93fea6d_45 (fen : Nat) :
    check_73eaa93fea6d_45 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_73eaa93fea6d_45 1999, check_73eaa93fea6d_45 2000, check_73eaa93fea6d_45 5000, check_73eaa93fea6d_45 5001) =
    (false, true, true, false) := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第四十八条　违反本条例规定，在城市、县城、镇规划区内，有下列情形之一的，按照下列规定处理：
（一）携犬进入本条例第十七条第一款第二项规定的场所或者公共交通工具的，由公安机关责令改正，可以处一百元以上五百元以下罚款；
（二）携犬出户不束犬链或者不由成年人牵领的，由公安机关责令改正，可以处五十元以上二百元以下罚款；
（三）携犬出户不及时清除犬粪的，由城市管理主管部门责令改正，可以处五十元以上二百元以下罚款；
（四）在居民生活区饲养列入禁养名录的烈性犬和大型犬，驱使或者放任犬只伤害、恐吓他人的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚；犬只对他人造成损害的，养犬人应当依法承担相应的民事责任；构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例规定，在城市、县城、镇规划区内，有下列情形之一的，按照下列规定处理：」
-/
def check_73eaa93fea6d_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_73eaa93fea6d_48 (x1 x2 x3 x4 : Bool) :
    check_73eaa93fea6d_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_73eaa93fea6d_48, and_assoc]
example : (check_73eaa93fea6d_48 false false false false, check_73eaa93fea6d_48 false false false true, check_73eaa93fea6d_48 true false false false) =
    (false, true, true) := by decide

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文
第二十六条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_3fefb085defd_26 := reached 20260301
theorem rule_3fefb085defd_26 (d : Nat) (h : check_3fefb085defd_26 d) (later : Nat) (le : d ≤ later) :
    check_3fefb085defd_26 later := reached_later h le
example : ¬ check_3fefb085defd_26 20260228 ∧ check_3fefb085defd_26 20260301 := by
  unfold check_3fefb085defd_26 reached
  decide

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文
第三十条　乡镇人民政府、街道办事处应当引导村民会议依法制定村民自治章程、村规民约。
村民自治章程、村规民约应当以社会主义核心价值观为引领，规范村民日常行为、维护公共秩序、保障群众权益、引导民风民俗，可以对尊老爱幼、婚丧礼俗、餐饮消费、垃圾分类、村容村貌管理等内容规定守规奖励和抵制约束的措施，并不得与宪法、法律、法规和国家的政策相抵触。
村民会议制定或者修改的村民自治章程、村规民约，应当在表决通过后十日内报乡镇人民政府、街道办事处备案。
日数余量 · 「十日内」
-/
def check_a625f311ba97_30 := remaining .day 10
theorem rule_a625f311ba97_30 (used : Nat) :
    (∃ r : Int, check_a625f311ba97_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a625f311ba97_30 .day 9, check_a625f311ba97_30 .day 10, check_a625f311ba97_30 .day 11, check_a625f311ba97_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文
第四十七条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_a625f311ba97_47 := reached 20220501
theorem rule_a625f311ba97_47 (d : Nat) (h : check_a625f311ba97_47 d) (later : Nat) (le : d ≤ later) :
    check_a625f311ba97_47 later := reached_later h le
example : ¬ check_a625f311ba97_47 20220430 ∧ check_a625f311ba97_47 20220501 := by
  unfold check_a625f311ba97_47 reached
  decide

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文
第二十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_8e079a8d6a6a_28 := reached 20260101
theorem rule_8e079a8d6a6a_28 (d : Nat) (h : check_8e079a8d6a6a_28 d) (later : Nat) (le : d ≤ later) :
    check_8e079a8d6a6a_28 later := reached_later h le
example : ¬ check_8e079a8d6a6a_28 20251231 ∧ check_8e079a8d6a6a_28 20260101 := by
  unfold check_8e079a8d6a6a_28 reached
  decide

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文
第十六条　违反本条例规定，有下列行为之一的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）在禁止燃放烟花爆竹的区域、地点燃放烟花爆竹的；
（二）在限制燃放烟花爆竹区域的禁止燃放时间内燃放烟花爆竹的；
（三）采取危害公共安全和人身财产安全的方式燃放烟花爆竹的。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_6699d9b01e21_16 := inBand 10000 50000
theorem rule_6699d9b01e21_16 (fen : Nat) :
    check_6699d9b01e21_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_6699d9b01e21_16 9999, check_6699d9b01e21_16 10000, check_6699d9b01e21_16 50000, check_6699d9b01e21_16 50001) =
    (false, true, true, false) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第八条　一个物业服务区域依法成立一个业主大会，业主大会由物业服务区域内全体业主组成。
建设单位或者前期物业服务人应当将业主入住情况及时报告县（区）人民政府住房城乡建设部门和街道办事处、乡镇人民政府。符合召开首次业主大会会议条件的，街道办事处、乡镇人民政府应当在六十日内组建业主大会筹备组。
筹备组由七人以上单数组成，其中业主所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处、乡镇人民政府的代表担任。筹备组中的业主代表经业主推荐、自荐或者居民委员会、村民委员会推荐，由街道办事处、乡镇人民政府确定。
日数余量 · 「六十日内」
-/
def check_690be2bd64f6_8 := remaining .day 60
theorem rule_690be2bd64f6_8 (used : Nat) :
    (∃ r : Int, check_690be2bd64f6_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_690be2bd64f6_8 .day 59, check_690be2bd64f6_8 .day 60, check_690be2bd64f6_8 .day 61, check_690be2bd64f6_8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第十七条　物业服务区域有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，经两次筹备组织召开业主大会会议，仍未选举出业主委员会的；
（三）业主委员会因任期届满或者成员缺额、被罢免等情形，需要重新选举，经街道办事处、乡镇人民政府两次指导、组织召开业主大会会议，仍未选举出新的业主委员会的。
任一情形 · 「物业服务区域有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会：」
-/
def check_690be2bd64f6_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_690be2bd64f6_17 (x1 x2 x3 : Bool) :
    check_690be2bd64f6_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_690be2bd64f6_17, and_assoc]
example : (check_690be2bd64f6_17 false false false, check_690be2bd64f6_17 false false true, check_690be2bd64f6_17 true false false) =
    (false, true, true) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第二十九条　物业服务合同终止的，原物业服务人应当在约定期限内退出物业服务区域，将物业服务用房、相关设施、物业服务所必需的相关资料等交还给业主委员会、决定自行管理的业主或者其指定的人，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况。未约定期限的，应当在合同终止之日起三十日内退出物业服务区域。
原物业服务人不得以业主欠交物业服务费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。
原物业服务人违反第一款规定的，不得请求业主支付物业服务合同终止后的物业服务费；造成业主损失的，应当赔偿损失。
日数余量 · 「三十日内」
-/
def check_690be2bd64f6_29 := remaining .day 30
theorem rule_690be2bd64f6_29 (used : Nat) :
    (∃ r : Int, check_690be2bd64f6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_690be2bd64f6_29 .day 29, check_690be2bd64f6_29 .day 30, check_690be2bd64f6_29 .day 31, check_690be2bd64f6_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第四十二条　违反本条例规定，物业服务人有下列情形之一的，由住房城乡建设部门给予处罚：
（一）违反本条例第二十六条第一款规定，未公示相关内容的，责令限期改正；逾期未改正的，处一千元以上五千元以下的罚款；
（二）违反本条例第二十七条第三款规定，采取停止或者以限时、限量等方式变相停止供水、供电、供气、供热，以及限制车辆进出等方式催交物业服务费的，责令限期改正；逾期未改正的，处二千元以上一万元以下的罚款；
（三）违反本条例第二十九条第一款规定，物业服务合同终止后，物业服务人拒不退出物业服务区域的，责令限期改正；逾期未改正的，处一万元以上十万元以下的罚款。
任一情形 · 「违反本条例规定，物业服务人有下列情形之一的，由住房城乡建设部门给予处罚：」
-/
def check_690be2bd64f6_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_690be2bd64f6_42 (x1 x2 x3 : Bool) :
    check_690be2bd64f6_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_690be2bd64f6_42, and_assoc]
example : (check_690be2bd64f6_42 false false false, check_690be2bd64f6_42 false false true, check_690be2bd64f6_42 true false false) =
    (false, true, true) := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第四十五条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_690be2bd64f6_45 := reached 20241001
theorem rule_690be2bd64f6_45 (d : Nat) (h : check_690be2bd64f6_45 d) (later : Nat) (le : d ≤ later) :
    check_690be2bd64f6_45 later := reached_later h le
example : ¬ check_690be2bd64f6_45 20240930 ∧ check_690be2bd64f6_45 20241001 := by
  unfold check_690be2bd64f6_45 reached
  decide

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文
第四十一条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_ac1a5c626e46_41 := reached 20190501
theorem rule_ac1a5c626e46_41 (d : Nat) (h : check_ac1a5c626e46_41 d) (later : Nat) (le : d ≤ later) :
    check_ac1a5c626e46_41 later := reached_later h le
example : ¬ check_ac1a5c626e46_41 20190430 ∧ check_ac1a5c626e46_41 20190501 := by
  unfold check_ac1a5c626e46_41 reached
  decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文
第三十九条　违反本条例第三十二条第一、三、四、六项规定的，由发展改革部门责令改正，处一万元以上五万元以下的罚款。给用户造成人身财产损害的，依法承担赔偿责任。
违反本条例第三十二条第二项规定的，由市场监督管理部门给予警告，责令返还违法收取的费用，并处违法收取费用一倍以上五倍以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a47a0798b4f2_39 := inBand 1000000 5000000
theorem rule_a47a0798b4f2_39 (fen : Nat) :
    check_a47a0798b4f2_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a47a0798b4f2_39 999999, check_a47a0798b4f2_39 1000000, check_a47a0798b4f2_39 5000000, check_a47a0798b4f2_39 5000001) =
    (false, true, true, false) := by decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文
第四十二条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_a47a0798b4f2_42 := reached 20250301
theorem rule_a47a0798b4f2_42 (d : Nat) (h : check_a47a0798b4f2_42 d) (later : Nat) (le : d ≤ later) :
    check_a47a0798b4f2_42 later := reached_later h le
example : ¬ check_a47a0798b4f2_42 20250228 ∧ check_a47a0798b4f2_42 20250301 := by
  unfold check_a47a0798b4f2_42 reached
  decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第十八条　物业服务企业作为电梯使用单位的，除履行本条例第十七条规定的义务外，还应当遵守下列规定：
（一）按照物业服务合同中约定的电梯安全使用管理方面的权利和义务，接受业主、业主大会、业主委员会的监督；
（二）在物业服务区域内显著位置及时公开电梯更新、改造、重大修理等重要事项相关信息；
（三）自电梯维护保养合同签订之日起五日内，在物业服务区域内显著位置公布维护保养单位的名称、资质、负责人、联系电话等信息；
（四）电梯发生故障影响正常使用，或者经检验、检测存在事故隐患的，及时向电梯所有权人或者业主委员会报告。
日数余量 · 「自电梯维护保养合同签订之日起五日内」
-/
def check_43edd8188fe4_18 := remaining .day 5
theorem rule_43edd8188fe4_18 (used : Nat) :
    (∃ r : Int, check_43edd8188fe4_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_43edd8188fe4_18 .day 4, check_43edd8188fe4_18 .day 5, check_43edd8188fe4_18 .day 6, check_43edd8188fe4_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第十九条　电梯使用单位变更的，原使用单位应当在变更之日起十五日内向新使用单位移交电梯安全技术档案。变更后使用单位不明确的，原使用单位应当向电梯所有权人移交电梯安全技术档案。
日数余量 · 「十五日内」
-/
def check_43edd8188fe4_19 := remaining .day 15
theorem rule_43edd8188fe4_19 (used : Nat) :
    (∃ r : Int, check_43edd8188fe4_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_43edd8188fe4_19 .day 14, check_43edd8188fe4_19 .day 15, check_43edd8188fe4_19 .day 16, check_43edd8188fe4_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第二十三条　电梯维护保养单位发现有下列情形之一的，应当及时向电梯使用单位提出停止使用电梯的书面意见，配合电梯使用单位采取有效的安全措施，并立即向电梯所在地的市场监督管理部门报告：
（一）使用未经检验、检测或者检验不合格电梯的；
（二）使用已经报停、报废电梯的；
（三）违规进行电梯修理、改造的；
（四）法律、法规规定的其他严重危及电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当及时向电梯使用单位提出停止使用电梯的书面意见，配合电梯使用单位采取有效的安全措施，并立即向电梯所在地的市场监督管理部门报告：」
-/
def check_43edd8188fe4_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_43edd8188fe4_23 (x1 x2 x3 x4 : Bool) :
    check_43edd8188fe4_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_43edd8188fe4_23, and_assoc]
example : (check_43edd8188fe4_23 false false false false, check_43edd8188fe4_23 false false false true, check_43edd8188fe4_23 true false false false) =
    (false, true, true) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第二十四条　电梯检验、检测机构应当依法从事电梯检验、检测，履行下列义务：
（一）建立电梯检验、检测数据库，在出具检验、检测报告后五日内，向特种设备安全监督管理系统上传电梯检验、检测信息；
（二）发现电梯存在严重事故隐患的，应当及时向电梯使用单位提出停止使用电梯的书面意见，并立即向电梯所在地的市场监督管理部门报告；
（三）法律、法规以及安全技术规范规定的其他义务。
日数余量 · 「五日内」
-/
def check_43edd8188fe4_24 := remaining .day 5
theorem rule_43edd8188fe4_24 (used : Nat) :
    (∃ r : Int, check_43edd8188fe4_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_43edd8188fe4_24 .day 4, check_43edd8188fe4_24 .day 5, check_43edd8188fe4_24 .day 6, check_43edd8188fe4_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第三十一条　违反本条例第十九条规定，电梯使用单位变更的，原使用单位未在变更之日起十五日内向新使用单位或者电梯所有权人移交电梯安全技术档案的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_43edd8188fe4_31 := inBand 1000000 10000000
theorem rule_43edd8188fe4_31 (fen : Nat) :
    check_43edd8188fe4_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_43edd8188fe4_31 999999, check_43edd8188fe4_31 1000000, check_43edd8188fe4_31 10000000, check_43edd8188fe4_31 10000001) =
    (false, true, true, false) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第三十二条　违反本条例第二十一条第一款第四项规定，电梯维护保养单位更换的电梯零部件不具有产品质量合格证明，新安装或者更换的主要部件、安全保护装置不同时具有产品质量合格证明和型式试验证书的，由市场监督管理部门责令限期改正，处一万元以上十万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_43edd8188fe4_32 := inBand 1000000 10000000
theorem rule_43edd8188fe4_32 (fen : Nat) :
    check_43edd8188fe4_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_43edd8188fe4_32 999999, check_43edd8188fe4_32 1000000, check_43edd8188fe4_32 10000000, check_43edd8188fe4_32 10000001) =
    (false, true, true, false) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第三十三条　违反本条例第二十二条规定，电梯生产、维护保养单位采用技术手段影响电梯正常运行的，由市场监督管理部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_43edd8188fe4_33 := inBand 1000000 5000000
theorem rule_43edd8188fe4_33 (fen : Nat) :
    check_43edd8188fe4_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_43edd8188fe4_33 999999, check_43edd8188fe4_33 1000000, check_43edd8188fe4_33 5000000, check_43edd8188fe4_33 5000001) =
    (false, true, true, false) := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第三十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_43edd8188fe4_34 := reached 20251001
theorem rule_43edd8188fe4_34 (d : Nat) (h : check_43edd8188fe4_34 d) (later : Nat) (le : d ≤ later) :
    check_43edd8188fe4_34 later := reached_later h le
example : ¬ check_43edd8188fe4_34 20250930 ∧ check_43edd8188fe4_34 20251001 := by
  unfold check_43edd8188fe4_34 reached
  decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第十六条　市、县（区）人民政府应当在红色文化物质资源保护名录公布之日起九十日内，对列入保护名录的不可移动红色文化物质资源，设置红色文化物质资源保护单位标志。
保护单位标志的样式由市人民政府文化和旅游主管部门统一制定。
任何单位和个人不得擅自设置、移动、涂改、损毁保护单位标志。
日数余量 · 「九十日内」
-/
def check_8f262eb76525_16 := remaining .day 90
theorem rule_8f262eb76525_16 (used : Nat) :
    (∃ r : Int, check_8f262eb76525_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_8f262eb76525_16 .day 89, check_8f262eb76525_16 .day 90, check_8f262eb76525_16 .day 91, check_8f262eb76525_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第五十条　违反本条例规定，擅自设置、移动、涂改、损毁红色文化物质资源保护单位标志的，由文化和旅游主管部门给予警告，责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8f262eb76525_50 := inBand 100000 500000
theorem rule_8f262eb76525_50 (fen : Nat) :
    check_8f262eb76525_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8f262eb76525_50 99999, check_8f262eb76525_50 100000, check_8f262eb76525_50 500000, check_8f262eb76525_50 500001) =
    (false, true, true, false) := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第五十二条　违反本条例规定，进行项目建设和工程施工，造成红色文化物质资源保护单位毁坏的，由文化和旅游主管部门责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_8f262eb76525_52 := inBand 5000000 50000000
theorem rule_8f262eb76525_52 (fen : Nat) :
    check_8f262eb76525_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8f262eb76525_52 4999999, check_8f262eb76525_52 5000000, check_8f262eb76525_52 50000000, check_8f262eb76525_52 50000001) =
    (false, true, true, false) := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第五十三条　违反本条例规定，修缮红色文化物质资源保护单位过程中，明显改变红色文化物质资源保护单位原状，损毁、改变主体结构及其附属设施的，由文化和旅游主管部门责令限期改正、恢复原状，造成严重后果的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8f262eb76525_53 := inBand 1000000 10000000
theorem rule_8f262eb76525_53 (fen : Nat) :
    check_8f262eb76525_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8f262eb76525_53 999999, check_8f262eb76525_53 1000000, check_8f262eb76525_53 10000000, check_8f262eb76525_53 10000001) =
    (false, true, true, false) := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第五十六条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_8f262eb76525_56 := reached 20200701
theorem rule_8f262eb76525_56 (d : Nat) (h : check_8f262eb76525_56 d) (later : Nat) (le : d ≤ later) :
    check_8f262eb76525_56 later := reached_later h le
example : ¬ check_8f262eb76525_56 20200630 ∧ check_8f262eb76525_56 20200701 := by
  unfold check_8f262eb76525_56 reached
  decide

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文
第六十条　违反本条例规定，侵占、损坏和擅自关闭、拆除农村公共卫生厕所设施、设备的，由环境卫生主管部门责令改正，对单位处一千元以上五千元以下的罚款，对个人处一百元以上五百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_43f16a4da418_60 := inBand 100000 500000
theorem rule_43f16a4da418_60 (fen : Nat) :
    check_43f16a4da418_60 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_43f16a4da418_60 99999, check_43f16a4da418_60 100000, check_43f16a4da418_60 500000, check_43f16a4da418_60 500001) =
    (false, true, true, false) := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文
第二十八条　重点保护区内禁止下列行为：
（一）开山、采石、开矿、开荒、挖沙、取土、修坟立碑等破坏景观、植被和地形地貌的行为；
（二）擅自采挖国家、省重点保护野生植物以及野生连翘、黄荆、杜鹃花、野菊花、小叶鼠李等本地特色植物；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）携带火种进入核心景区，在禁火期、禁火区内吸烟、点火、燃放烟花爆竹或者孔明灯、祭祀用火等；
（五）规模化养殖畜禽；
（六）非法零星采集鹅卵石、麦饭石、化石等景观石或者珍稀岩石；
（七）在景物或者设施上刻划、涂污；
（八）乱扔垃圾；
（九）其他破坏蒙山风景名胜资源的行为。
禁止行为 · 「重点保护区内禁止下列行为：」
-/
def check_211ac0401dbe_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_211ac0401dbe_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_211ac0401dbe_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_211ac0401dbe_28, and_assoc]
example : (check_211ac0401dbe_28 false false false false false false false false false, check_211ac0401dbe_28 false false false false false false false false true, check_211ac0401dbe_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文
第四十条　违反本条例规定，在重点保护区内擅自采挖野生连翘、黄荆、杜鹃花、野菊花、小叶鼠李等本地特色植物的，由风景名胜区主管部门或者蒙山风景名胜区管理机构责令停止违法行为，没收所采挖的植物，可以并处二百元以上二千元以下罚款，有违法所得的，没收违法所得。擅自采挖国家、省重点保护野生植物的，依照《中华人民共和国野生植物保护条例》等法律、法规的有关规定追究法律责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_211ac0401dbe_40 := inBand 20000 200000
theorem rule_211ac0401dbe_40 (fen : Nat) :
    check_211ac0401dbe_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_211ac0401dbe_40 19999, check_211ac0401dbe_40 20000, check_211ac0401dbe_40 200000, check_211ac0401dbe_40 200001) =
    (false, true, true, false) := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文
第四十一条　违反本条例规定，在重点保护区内非法零星采集鹅卵石、麦饭石、化石等景观石或者珍稀岩石的，由风景名胜区主管部门或者蒙山风景名胜区管理机构责令停止违法行为，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_211ac0401dbe_41 := inBand 5000 50000
theorem rule_211ac0401dbe_41 (fen : Nat) :
    check_211ac0401dbe_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_211ac0401dbe_41 4999, check_211ac0401dbe_41 5000, check_211ac0401dbe_41 50000, check_211ac0401dbe_41 50001) =
    (false, true, true, false) := by decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文
第十七条　分散式饮用水水源保护范围内禁止下列行为：
（一）清洗装贮过有毒有害物品的容器、车辆；
（二）使用剧毒、高毒、高残留农药；
（三）建设畜禽养殖场、养殖小区或者从事有污染物排放的集中式畜禽养殖活动；
（四）设置厕所，堆放生活垃圾、粪便、工业固体废物；
（五）向水体倾倒、排放生活垃圾、污水以及其他可能污染水体的物质；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「分散式饮用水水源保护范围内禁止下列行为：」
-/
def check_24b216551924_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_24b216551924_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_24b216551924_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_24b216551924_17, and_assoc]
example : (check_24b216551924_17 false false false false false false, check_24b216551924_17 false false false false false true, check_24b216551924_17 true false false false false false) =
    (false, true, true) := by decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文
第三十二条　违反本条例规定，在饮用水水源一级保护区内组织进行餐饮、旅游、游泳、垂钓、水上训练、露营、影视拍摄或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事可能污染饮用水水体活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_24b216551924_32 := inBand 2000000 10000000
theorem rule_24b216551924_32 (fen : Nat) :
    check_24b216551924_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_24b216551924_32 1999999, check_24b216551924_32 2000000, check_24b216551924_32 10000000, check_24b216551924_32 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
