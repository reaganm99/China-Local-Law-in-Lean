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

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第二十三条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2caf5d37421_23 := reached 20051001
theorem rule_b2caf5d37421_23 (d : Nat) (h : check_b2caf5d37421_23 d) (later : Nat) (le : d ≤ later) :
    check_b2caf5d37421_23 later := reached_later h le
example : ¬ check_b2caf5d37421_23 20050930 ∧ check_b2caf5d37421_23 20051001 := by
  unfold check_b2caf5d37421_23 reached
  decide

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第七十六条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98ff8c4e68c3_76 := reached 20100101
theorem rule_98ff8c4e68c3_76 (d : Nat) (h : check_98ff8c4e68c3_76 d) (later : Nat) (le : d ≤ later) :
    check_98ff8c4e68c3_76 later := reached_later h le
example : ¬ check_98ff8c4e68c3_76 20091231 ∧ check_98ff8c4e68c3_76 20100101 := by
  unfold check_98ff8c4e68c3_76 reached
  decide

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第三十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f76d631a3164_32 (published day : Nat) := reached published day
theorem rule_f76d631a3164_32 (published d later : Nat) (h : check_f76d631a3164_32 published d) (le : d ≤ later) :
    check_f76d631a3164_32 published later := reached_later h le
example : ¬ check_f76d631a3164_32 20240229 20240228 := by
  unfold check_f76d631a3164_32 reached
  decide
example : check_f76d631a3164_32 20240229 20240229 ∧ check_f76d631a3164_32 20240229 20240301 := by
  unfold check_f76d631a3164_32 reached
  decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第五十一条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5bceec54f28_51 := reached 20151001
theorem rule_f5bceec54f28_51 (d : Nat) (h : check_f5bceec54f28_51 d) (later : Nat) (le : d ≤ later) :
    check_f5bceec54f28_51 later := reached_later h le
example : ¬ check_f5bceec54f28_51 20150930 ∧ check_f5bceec54f28_51 20151001 := by
  unfold check_f5bceec54f28_51 reached
  decide

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第十二条（节选）　本办法自2003年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_709ceb54c78c_12 := reached 20031101
theorem rule_709ceb54c78c_12 (d : Nat) (h : check_709ceb54c78c_12 d) (later : Nat) (le : d ≤ later) :
    check_709ceb54c78c_12 later := reached_later h le
example : ¬ check_709ceb54c78c_12 20031031 ∧ check_709ceb54c78c_12 20031101 := by
  unfold check_709ceb54c78c_12 reached
  decide

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第三十三条（节选）　本规定自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a853768c455c_33 := reached 20021101
theorem rule_a853768c455c_33 (d : Nat) (h : check_a853768c455c_33 d) (later : Nat) (le : d ≤ later) :
    check_a853768c455c_33 later := reached_later h le
example : ¬ check_a853768c455c_33 20021031 ∧ check_a853768c455c_33 20021101 := by
  unfold check_a853768c455c_33 reached
  decide

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第四十一条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0328901fc30f_41 (published day : Nat) := reached published day
theorem rule_0328901fc30f_41 (published d later : Nat) (h : check_0328901fc30f_41 published d) (le : d ≤ later) :
    check_0328901fc30f_41 published later := reached_later h le
example : ¬ check_0328901fc30f_41 20240229 20240228 := by
  unfold check_0328901fc30f_41 reached
  decide
example : check_0328901fc30f_41 20240229 20240229 ∧ check_0328901fc30f_41 20240229 20240301 := by
  unfold check_0328901fc30f_41 reached
  decide

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第七十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54d1c01650ec_75 (published day : Nat) := reached published day
theorem rule_54d1c01650ec_75 (published d later : Nat) (h : check_54d1c01650ec_75 published d) (le : d ≤ later) :
    check_54d1c01650ec_75 published later := reached_later h le
example : ¬ check_54d1c01650ec_75 20240229 20240228 := by
  unfold check_54d1c01650ec_75 reached
  decide
example : check_54d1c01650ec_75 20240229 20240229 ∧ check_54d1c01650ec_75 20240229 20240301 := by
  unfold check_54d1c01650ec_75 reached
  decide

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十八条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4ffc7ba2a70_38 := reached 20120301
theorem rule_d4ffc7ba2a70_38 (d : Nat) (h : check_d4ffc7ba2a70_38 d) (later : Nat) (le : d ≤ later) :
    check_d4ffc7ba2a70_38 later := reached_later h le
example : ¬ check_d4ffc7ba2a70_38 20120229 ∧ check_d4ffc7ba2a70_38 20120301 := by
  unfold check_d4ffc7ba2a70_38 reached
  decide

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第二十五条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_369c706ad985_25 := reached 20120901
theorem rule_369c706ad985_25 (d : Nat) (h : check_369c706ad985_25 d) (later : Nat) (le : d ≤ later) :
    check_369c706ad985_25 later := reached_later h le
example : ¬ check_369c706ad985_25 20120831 ∧ check_369c706ad985_25 20120901 := by
  unfold check_369c706ad985_25 reached
  decide

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第六十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c39065599ce_69 := reached 20210101
theorem rule_6c39065599ce_69 (d : Nat) (h : check_6c39065599ce_69 d) (later : Nat) (le : d ≤ later) :
    check_6c39065599ce_69 later := reached_later h le
example : ¬ check_6c39065599ce_69 20201231 ∧ check_6c39065599ce_69 20210101 := by
  unfold check_6c39065599ce_69 reached
  decide

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c17d88d1e05_46 (published day : Nat) := reached published day
theorem rule_3c17d88d1e05_46 (published d later : Nat) (h : check_3c17d88d1e05_46 published d) (le : d ≤ later) :
    check_3c17d88d1e05_46 published later := reached_later h le
example : ¬ check_3c17d88d1e05_46 20240229 20240228 := by
  unfold check_3c17d88d1e05_46 reached
  decide
example : check_3c17d88d1e05_46 20240229 20240229 ∧ check_3c17d88d1e05_46 20240229 20240301 := by
  unfold check_3c17d88d1e05_46 reached
  decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第五十五条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a01acc47c94e_55 := reached 20140901
theorem rule_a01acc47c94e_55 (d : Nat) (h : check_a01acc47c94e_55 d) (later : Nat) (le : d ≤ later) :
    check_a01acc47c94e_55 later := reached_later h le
example : ¬ check_a01acc47c94e_55 20140831 ∧ check_a01acc47c94e_55 20140901 := by
  unfold check_a01acc47c94e_55 reached
  decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第四十二条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e32593167a61_42 := reached 20080101
theorem rule_e32593167a61_42 (d : Nat) (h : check_e32593167a61_42 d) (later : Nat) (le : d ≤ later) :
    check_e32593167a61_42 later := reached_later h le
example : ¬ check_e32593167a61_42 20071231 ∧ check_e32593167a61_42 20080101 := by
  unfold check_e32593167a61_42 reached
  decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第五十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e295a5e49ce0_51 := reached 20180301
theorem rule_e295a5e49ce0_51 (d : Nat) (h : check_e295a5e49ce0_51 d) (later : Nat) (le : d ≤ later) :
    check_e295a5e49ce0_51 later := reached_later h le
example : ¬ check_e295a5e49ce0_51 20180228 ∧ check_e295a5e49ce0_51 20180301 := by
  unfold check_e295a5e49ce0_51 reached
  decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第四十七条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2dc39b38b2df_47 := reached 20131201
theorem rule_2dc39b38b2df_47 (d : Nat) (h : check_2dc39b38b2df_47 d) (later : Nat) (le : d ≤ later) :
    check_2dc39b38b2df_47 later := reached_later h le
example : ¬ check_2dc39b38b2df_47 20131130 ∧ check_2dc39b38b2df_47 20131201 := by
  unfold check_2dc39b38b2df_47 reached
  decide

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_207bebde888f_34 (published day : Nat) := reached published day
theorem rule_207bebde888f_34 (published d later : Nat) (h : check_207bebde888f_34 published d) (le : d ≤ later) :
    check_207bebde888f_34 published later := reached_later h le
example : ¬ check_207bebde888f_34 20240229 20240228 := by
  unfold check_207bebde888f_34 reached
  decide
example : check_207bebde888f_34 20240229 20240229 ∧ check_207bebde888f_34 20240229 20240301 := by
  unfold check_207bebde888f_34 reached
  decide

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第四十一条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5717aae8232a_41 := reached 20071101
theorem rule_5717aae8232a_41 (d : Nat) (h : check_5717aae8232a_41 d) (later : Nat) (le : d ≤ later) :
    check_5717aae8232a_41 later := reached_later h le
example : ¬ check_5717aae8232a_41 20071031 ∧ check_5717aae8232a_41 20071101 := by
  unfold check_5717aae8232a_41 reached
  decide

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cac238dd912a_36 (published day : Nat) := reached published day
theorem rule_cac238dd912a_36 (published d later : Nat) (h : check_cac238dd912a_36 published d) (le : d ≤ later) :
    check_cac238dd912a_36 published later := reached_later h le
example : ¬ check_cac238dd912a_36 20240229 20240228 := by
  unfold check_cac238dd912a_36 reached
  decide
example : check_cac238dd912a_36 20240229 20240229 ∧ check_cac238dd912a_36 20240229 20240301 := by
  unfold check_cac238dd912a_36 reached
  decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第六十二条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8ff79c0c7bf_62 := reached 20181201
theorem rule_c8ff79c0c7bf_62 (d : Nat) (h : check_c8ff79c0c7bf_62 d) (later : Nat) (le : d ≤ later) :
    check_c8ff79c0c7bf_62 later := reached_later h le
example : ¬ check_c8ff79c0c7bf_62 20181130 ∧ check_c8ff79c0c7bf_62 20181201 := by
  unfold check_c8ff79c0c7bf_62 reached
  decide

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第三十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32692cda7987_35 := reached 20080101
theorem rule_32692cda7987_35 (d : Nat) (h : check_32692cda7987_35 d) (later : Nat) (le : d ≤ later) :
    check_32692cda7987_35 later := reached_later h le
example : ¬ check_32692cda7987_35 20071231 ∧ check_32692cda7987_35 20080101 := by
  unfold check_32692cda7987_35 reached
  decide

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4b877a29718_24 (published day : Nat) := reached published day
theorem rule_d4b877a29718_24 (published d later : Nat) (h : check_d4b877a29718_24 published d) (le : d ≤ later) :
    check_d4b877a29718_24 published later := reached_later h le
example : ¬ check_d4b877a29718_24 20240229 20240228 := by
  unfold check_d4b877a29718_24 reached
  decide
example : check_d4b877a29718_24 20240229 20240229 ∧ check_d4b877a29718_24 20240229 20240301 := by
  unfold check_d4b877a29718_24 reached
  decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第五十六条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_902dd3cdc014_56 := reached 20100501
theorem rule_902dd3cdc014_56 (d : Nat) (h : check_902dd3cdc014_56 d) (later : Nat) (le : d ≤ later) :
    check_902dd3cdc014_56 later := reached_later h le
example : ¬ check_902dd3cdc014_56 20100430 ∧ check_902dd3cdc014_56 20100501 := by
  unfold check_902dd3cdc014_56 reached
  decide

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第二十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7effc0f8ff6e_22 (published day : Nat) := reached published day
theorem rule_7effc0f8ff6e_22 (published d later : Nat) (h : check_7effc0f8ff6e_22 published d) (le : d ≤ later) :
    check_7effc0f8ff6e_22 published later := reached_later h le
example : ¬ check_7effc0f8ff6e_22 20240229 20240228 := by
  unfold check_7effc0f8ff6e_22 reached
  decide
example : check_7effc0f8ff6e_22 20240229 20240229 ∧ check_7effc0f8ff6e_22 20240229 20240301 := by
  unfold check_7effc0f8ff6e_22 reached
  decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第六十二条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7912c8cb29ce_62 := reached 20131001
theorem rule_7912c8cb29ce_62 (d : Nat) (h : check_7912c8cb29ce_62 d) (later : Nat) (le : d ≤ later) :
    check_7912c8cb29ce_62 later := reached_later h le
example : ¬ check_7912c8cb29ce_62 20130930 ∧ check_7912c8cb29ce_62 20131001 := by
  unfold check_7912c8cb29ce_62 reached
  decide

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87fc29f19990_23 (published day : Nat) := reached published day
theorem rule_87fc29f19990_23 (published d later : Nat) (h : check_87fc29f19990_23 published d) (le : d ≤ later) :
    check_87fc29f19990_23 published later := reached_later h le
example : ¬ check_87fc29f19990_23 20240229 20240228 := by
  unfold check_87fc29f19990_23 reached
  decide
example : check_87fc29f19990_23 20240229 20240229 ∧ check_87fc29f19990_23 20240229 20240301 := by
  unfold check_87fc29f19990_23 reached
  decide

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第二十二条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fedf9fe73e64_22 := reached 20140501
theorem rule_fedf9fe73e64_22 (d : Nat) (h : check_fedf9fe73e64_22 d) (later : Nat) (le : d ≤ later) :
    check_fedf9fe73e64_22 later := reached_later h le
example : ¬ check_fedf9fe73e64_22 20140430 ∧ check_fedf9fe73e64_22 20140501 := by
  unfold check_fedf9fe73e64_22 reached
  decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第五十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e7762a63ea7_53 := reached 20200301
theorem rule_0e7762a63ea7_53 (d : Nat) (h : check_0e7762a63ea7_53 d) (later : Nat) (le : d ≤ later) :
    check_0e7762a63ea7_53 later := reached_later h le
example : ¬ check_0e7762a63ea7_53 20200229 ∧ check_0e7762a63ea7_53 20200301 := by
  unfold check_0e7762a63ea7_53 reached
  decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第六十一条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e09e07284c3_61 (published day : Nat) := reached published day
theorem rule_1e09e07284c3_61 (published d later : Nat) (h : check_1e09e07284c3_61 published d) (le : d ≤ later) :
    check_1e09e07284c3_61 published later := reached_later h le
example : ¬ check_1e09e07284c3_61 20240229 20240228 := by
  unfold check_1e09e07284c3_61 reached
  decide
example : check_1e09e07284c3_61 20240229 20240229 ∧ check_1e09e07284c3_61 20240229 20240301 := by
  unfold check_1e09e07284c3_61 reached
  decide

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8eb69f845e54_19 (published day : Nat) := reached published day
theorem rule_8eb69f845e54_19 (published d later : Nat) (h : check_8eb69f845e54_19 published d) (le : d ≤ later) :
    check_8eb69f845e54_19 published later := reached_later h le
example : ¬ check_8eb69f845e54_19 20240229 20240228 := by
  unfold check_8eb69f845e54_19 reached
  decide
example : check_8eb69f845e54_19 20240229 20240229 ∧ check_8eb69f845e54_19 20240229 20240301 := by
  unfold check_8eb69f845e54_19 reached
  decide

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第三十四条（节选）　本条例自1996年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9bad2dc8c42_34 := reached 19960701
theorem rule_f9bad2dc8c42_34 (d : Nat) (h : check_f9bad2dc8c42_34 d) (later : Nat) (le : d ≤ later) :
    check_f9bad2dc8c42_34 later := reached_later h le
example : ¬ check_f9bad2dc8c42_34 19960630 ∧ check_f9bad2dc8c42_34 19960701 := by
  unfold check_f9bad2dc8c42_34 reached
  decide

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第三十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8da92f8a6530_36 := reached 20140101
theorem rule_8da92f8a6530_36 (d : Nat) (h : check_8da92f8a6530_36 d) (later : Nat) (le : d ≤ later) :
    check_8da92f8a6530_36 later := reached_later h le
example : ¬ check_8da92f8a6530_36 20131231 ∧ check_8da92f8a6530_36 20140101 := by
  unfold check_8da92f8a6530_36 reached
  decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第六十三条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_980f8451f170_63 := reached 20120501
theorem rule_980f8451f170_63 (d : Nat) (h : check_980f8451f170_63 d) (later : Nat) (le : d ≤ later) :
    check_980f8451f170_63 later := reached_later h le
example : ¬ check_980f8451f170_63 20120430 ∧ check_980f8451f170_63 20120501 := by
  unfold check_980f8451f170_63 reached
  decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第四十七条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e603cd6703c_47 := reached 20250101
theorem rule_3e603cd6703c_47 (d : Nat) (h : check_3e603cd6703c_47 d) (later : Nat) (le : d ≤ later) :
    check_3e603cd6703c_47 later := reached_later h le
example : ¬ check_3e603cd6703c_47 20241231 ∧ check_3e603cd6703c_47 20250101 := by
  unfold check_3e603cd6703c_47 reached
  decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第五十一条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ee3cbba4920_51 := reached 20050701
theorem rule_7ee3cbba4920_51 (d : Nat) (h : check_7ee3cbba4920_51 d) (later : Nat) (le : d ≤ later) :
    check_7ee3cbba4920_51 later := reached_later h le
example : ¬ check_7ee3cbba4920_51 20050630 ∧ check_7ee3cbba4920_51 20050701 := by
  unfold check_7ee3cbba4920_51 reached
  decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第五十一条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0655d78b77ae_51 := reached 20230101
theorem rule_0655d78b77ae_51 (d : Nat) (h : check_0655d78b77ae_51 d) (later : Nat) (le : d ≤ later) :
    check_0655d78b77ae_51 later := reached_later h le
example : ¬ check_0655d78b77ae_51 20221231 ∧ check_0655d78b77ae_51 20230101 := by
  unfold check_0655d78b77ae_51 reached
  decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第二十八条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68e7e3060abe_28 := reached 20120301
theorem rule_68e7e3060abe_28 (d : Nat) (h : check_68e7e3060abe_28 d) (later : Nat) (le : d ≤ later) :
    check_68e7e3060abe_28 later := reached_later h le
example : ¬ check_68e7e3060abe_28 20120229 ∧ check_68e7e3060abe_28 20120301 := by
  unfold check_68e7e3060abe_28 reached
  decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第四十六条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_344b89e5164a_46 := reached 20150301
theorem rule_344b89e5164a_46 (d : Nat) (h : check_344b89e5164a_46 d) (later : Nat) (le : d ≤ later) :
    check_344b89e5164a_46 later := reached_later h le
example : ¬ check_344b89e5164a_46 20150228 ∧ check_344b89e5164a_46 20150301 := by
  unfold check_344b89e5164a_46 reached
  decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da28f18c756f_38 (published day : Nat) := reached published day
theorem rule_da28f18c756f_38 (published d later : Nat) (h : check_da28f18c756f_38 published d) (le : d ≤ later) :
    check_da28f18c756f_38 published later := reached_later h le
example : ¬ check_da28f18c756f_38 20240229 20240228 := by
  unfold check_da28f18c756f_38 reached
  decide
example : check_da28f18c756f_38 20240229 20240229 ∧ check_da28f18c756f_38 20240229 20240301 := by
  unfold check_da28f18c756f_38 reached
  decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e93f5c3223c4_49 := reached 20160101
theorem rule_e93f5c3223c4_49 (d : Nat) (h : check_e93f5c3223c4_49 d) (later : Nat) (le : d ≤ later) :
    check_e93f5c3223c4_49 later := reached_later h le
example : ¬ check_e93f5c3223c4_49 20151231 ∧ check_e93f5c3223c4_49 20160101 := by
  unfold check_e93f5c3223c4_49 reached
  decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第七十七条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bab600ae07f_77 := reached 20200101
theorem rule_3bab600ae07f_77 (d : Nat) (h : check_3bab600ae07f_77 d) (later : Nat) (le : d ≤ later) :
    check_3bab600ae07f_77 later := reached_later h le
example : ¬ check_3bab600ae07f_77 20191231 ∧ check_3bab600ae07f_77 20200101 := by
  unfold check_3bab600ae07f_77 reached
  decide

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第二十条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0ce3d3cc229_20 := reached 20051201
theorem rule_c0ce3d3cc229_20 (d : Nat) (h : check_c0ce3d3cc229_20 d) (later : Nat) (le : d ≤ later) :
    check_c0ce3d3cc229_20 later := reached_later h le
example : ¬ check_c0ce3d3cc229_20 20051130 ∧ check_c0ce3d3cc229_20 20051201 := by
  unfold check_c0ce3d3cc229_20 reached
  decide

/- 《山东省地方政府规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128908b9d4728
原文节选
第五条（节选）　本规定自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a53c3bfb2ccf_5 := reached 20170901
theorem rule_a53c3bfb2ccf_5 (d : Nat) (h : check_a53c3bfb2ccf_5 d) (later : Nat) (le : d ≤ later) :
    check_a53c3bfb2ccf_5 later := reached_later h le
example : ¬ check_a53c3bfb2ccf_5 20170831 ∧ check_a53c3bfb2ccf_5 20170901 := by
  unfold check_a53c3bfb2ccf_5 reached
  decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第九十三条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a3ad8d73c99_93 := reached 20170301
theorem rule_0a3ad8d73c99_93 (d : Nat) (h : check_0a3ad8d73c99_93 d) (later : Nat) (le : d ≤ later) :
    check_0a3ad8d73c99_93 later := reached_later h le
example : ¬ check_0a3ad8d73c99_93 20170228 ∧ check_0a3ad8d73c99_93 20170301 := by
  unfold check_0a3ad8d73c99_93 reached
  decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第五十八条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_071ecaa0feff_58 := reached 20160701
theorem rule_071ecaa0feff_58 (d : Nat) (h : check_071ecaa0feff_58 d) (later : Nat) (le : d ≤ later) :
    check_071ecaa0feff_58 later := reached_later h le
example : ¬ check_071ecaa0feff_58 20160630 ∧ check_071ecaa0feff_58 20160701 := by
  unfold check_071ecaa0feff_58 reached
  decide

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第二十六条（节选）　本条例自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea48909bb21a_26 := reached 20080801
theorem rule_ea48909bb21a_26 (d : Nat) (h : check_ea48909bb21a_26 d) (later : Nat) (le : d ≤ later) :
    check_ea48909bb21a_26 later := reached_later h le
example : ¬ check_ea48909bb21a_26 20080731 ∧ check_ea48909bb21a_26 20080801 := by
  unfold check_ea48909bb21a_26 reached
  decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第七十六条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7633544400d9_76 := reached 20121201
theorem rule_7633544400d9_76 (d : Nat) (h : check_7633544400d9_76 d) (later : Nat) (le : d ≤ later) :
    check_7633544400d9_76 later := reached_later h le
example : ¬ check_7633544400d9_76 20121130 ∧ check_7633544400d9_76 20121201 := by
  unfold check_7633544400d9_76 reached
  decide

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64e2ab4459f9_44 (published day : Nat) := reached published day
theorem rule_64e2ab4459f9_44 (published d later : Nat) (h : check_64e2ab4459f9_44 published d) (le : d ≤ later) :
    check_64e2ab4459f9_44 published later := reached_later h le
example : ¬ check_64e2ab4459f9_44 20240229 20240228 := by
  unfold check_64e2ab4459f9_44 reached
  decide
example : check_64e2ab4459f9_44 20240229 20240229 ∧ check_64e2ab4459f9_44 20240229 20240301 := by
  unfold check_64e2ab4459f9_44 reached
  decide

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bf4cc48da8f_31 (published day : Nat) := reached published day
theorem rule_3bf4cc48da8f_31 (published d later : Nat) (h : check_3bf4cc48da8f_31 published d) (le : d ≤ later) :
    check_3bf4cc48da8f_31 published later := reached_later h le
example : ¬ check_3bf4cc48da8f_31 20240229 20240228 := by
  unfold check_3bf4cc48da8f_31 reached
  decide
example : check_3bf4cc48da8f_31 20240229 20240229 ∧ check_3bf4cc48da8f_31 20240229 20240301 := by
  unfold check_3bf4cc48da8f_31 reached
  decide

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第三十三条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b9c7bb76098_33 := reached 20040701
theorem rule_8b9c7bb76098_33 (d : Nat) (h : check_8b9c7bb76098_33 d) (later : Nat) (le : d ≤ later) :
    check_8b9c7bb76098_33 later := reached_later h le
example : ¬ check_8b9c7bb76098_33 20040630 ∧ check_8b9c7bb76098_33 20040701 := by
  unfold check_8b9c7bb76098_33 reached
  decide

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第六十五条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c7edd3960be_65 := reached 20161001
theorem rule_9c7edd3960be_65 (d : Nat) (h : check_9c7edd3960be_65 d) (later : Nat) (le : d ≤ later) :
    check_9c7edd3960be_65 later := reached_later h le
example : ¬ check_9c7edd3960be_65 20160930 ∧ check_9c7edd3960be_65 20161001 := by
  unfold check_9c7edd3960be_65 reached
  decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第五十一条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a96df763123_51 := reached 20161101
theorem rule_3a96df763123_51 (d : Nat) (h : check_3a96df763123_51 d) (later : Nat) (le : d ≤ later) :
    check_3a96df763123_51 later := reached_later h le
example : ¬ check_3a96df763123_51 20161031 ∧ check_3a96df763123_51 20161101 := by
  unfold check_3a96df763123_51 reached
  decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十九条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a21d4f72ac0_69 := reached 20260901
theorem rule_4a21d4f72ac0_69 (d : Nat) (h : check_4a21d4f72ac0_69 d) (later : Nat) (le : d ≤ later) :
    check_4a21d4f72ac0_69 later := reached_later h le
example : ¬ check_4a21d4f72ac0_69 20260831 ∧ check_4a21d4f72ac0_69 20260901 := by
  unfold check_4a21d4f72ac0_69 reached
  decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第七十八条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1aa457435d95_78 := reached 20200101
theorem rule_1aa457435d95_78 (d : Nat) (h : check_1aa457435d95_78 d) (later : Nat) (le : d ≤ later) :
    check_1aa457435d95_78 later := reached_later h le
example : ¬ check_1aa457435d95_78 20191231 ∧ check_1aa457435d95_78 20200101 := by
  unfold check_1aa457435d95_78 reached
  decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc2341f87d88_37 (published day : Nat) := reached published day
theorem rule_cc2341f87d88_37 (published d later : Nat) (h : check_cc2341f87d88_37 published d) (le : d ≤ later) :
    check_cc2341f87d88_37 published later := reached_later h le
example : ¬ check_cc2341f87d88_37 20240229 20240228 := by
  unfold check_cc2341f87d88_37 reached
  decide
example : check_cc2341f87d88_37 20240229 20240229 ∧ check_cc2341f87d88_37 20240229 20240301 := by
  unfold check_cc2341f87d88_37 reached
  decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第四十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff7f1656ee46_46 (published day : Nat) := reached published day
theorem rule_ff7f1656ee46_46 (published d later : Nat) (h : check_ff7f1656ee46_46 published d) (le : d ≤ later) :
    check_ff7f1656ee46_46 published later := reached_later h le
example : ¬ check_ff7f1656ee46_46 20240229 20240228 := by
  unfold check_ff7f1656ee46_46 reached
  decide
example : check_ff7f1656ee46_46 20240229 20240229 ∧ check_ff7f1656ee46_46 20240229 20240301 := by
  unfold check_ff7f1656ee46_46 reached
  decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第六十六条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23bea56af515_66 := reached 20140101
theorem rule_23bea56af515_66 (d : Nat) (h : check_23bea56af515_66 d) (later : Nat) (le : d ≤ later) :
    check_23bea56af515_66 later := reached_later h le
example : ¬ check_23bea56af515_66 20131231 ∧ check_23bea56af515_66 20140101 := by
  unfold check_23bea56af515_66 reached
  decide

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十九条（节选）　本办法自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bb3173de388_19 := reached 20040701
theorem rule_2bb3173de388_19 (d : Nat) (h : check_2bb3173de388_19 d) (later : Nat) (le : d ≤ later) :
    check_2bb3173de388_19 later := reached_later h le
example : ¬ check_2bb3173de388_19 20040630 ∧ check_2bb3173de388_19 20040701 := by
  unfold check_2bb3173de388_19 reached
  decide

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_feb9c044a4c4_58 (published day : Nat) := reached published day
theorem rule_feb9c044a4c4_58 (published d later : Nat) (h : check_feb9c044a4c4_58 published d) (le : d ≤ later) :
    check_feb9c044a4c4_58 published later := reached_later h le
example : ¬ check_feb9c044a4c4_58 20240229 20240228 := by
  unfold check_feb9c044a4c4_58 reached
  decide
example : check_feb9c044a4c4_58 20240229 20240229 ∧ check_feb9c044a4c4_58 20240229 20240301 := by
  unfold check_feb9c044a4c4_58 reached
  decide

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五十五条（节选）　本办法自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6abcebca8cd5_55 := reached 20050701
theorem rule_6abcebca8cd5_55 (d : Nat) (h : check_6abcebca8cd5_55 d) (later : Nat) (le : d ≤ later) :
    check_6abcebca8cd5_55 later := reached_later h le
example : ¬ check_6abcebca8cd5_55 20050630 ∧ check_6abcebca8cd5_55 20050701 := by
  unfold check_6abcebca8cd5_55 reached
  decide

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf515eb8c550_23 (published day : Nat) := reached published day
theorem rule_cf515eb8c550_23 (published d later : Nat) (h : check_cf515eb8c550_23 published d) (le : d ≤ later) :
    check_cf515eb8c550_23 published later := reached_later h le
example : ¬ check_cf515eb8c550_23 20240229 20240228 := by
  unfold check_cf515eb8c550_23 reached
  decide
example : check_cf515eb8c550_23 20240229 20240229 ∧ check_cf515eb8c550_23 20240229 20240301 := by
  unfold check_cf515eb8c550_23 reached
  decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十六条（节选）　本办法自2026年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b19ac689f38_56 := reached 20260401
theorem rule_6b19ac689f38_56 (d : Nat) (h : check_6b19ac689f38_56 d) (later : Nat) (le : d ≤ later) :
    check_6b19ac689f38_56 later := reached_later h le
example : ¬ check_6b19ac689f38_56 20260331 ∧ check_6b19ac689f38_56 20260401 := by
  unfold check_6b19ac689f38_56 reached
  decide

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第六十五条（节选）　本办法自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6aa27b1e2a6_65 := reached 20120901
theorem rule_e6aa27b1e2a6_65 (d : Nat) (h : check_e6aa27b1e2a6_65 d) (later : Nat) (le : d ≤ later) :
    check_e6aa27b1e2a6_65 later := reached_later h le
example : ¬ check_e6aa27b1e2a6_65 20120831 ∧ check_e6aa27b1e2a6_65 20120901 := by
  unfold check_e6aa27b1e2a6_65 reached
  decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第四十二条（节选）　本办法自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18009cbf8e22_42 := reached 20030101
theorem rule_18009cbf8e22_42 (d : Nat) (h : check_18009cbf8e22_42 d) (later : Nat) (le : d ≤ later) :
    check_18009cbf8e22_42 later := reached_later h le
example : ¬ check_18009cbf8e22_42 20021231 ∧ check_18009cbf8e22_42 20030101 := by
  unfold check_18009cbf8e22_42 reached
  decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三十七条（节选）　本办法自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f44f060c38a5_37 := reached 20011201
theorem rule_f44f060c38a5_37 (d : Nat) (h : check_f44f060c38a5_37 d) (later : Nat) (le : d ≤ later) :
    check_f44f060c38a5_37 later := reached_later h le
example : ¬ check_f44f060c38a5_37 20011130 ∧ check_f44f060c38a5_37 20011201 := by
  unfold check_f44f060c38a5_37 reached
  decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第三十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a7041358959_31 (published day : Nat) := reached published day
theorem rule_0a7041358959_31 (published d later : Nat) (h : check_0a7041358959_31 published d) (le : d ≤ later) :
    check_0a7041358959_31 published later := reached_later h le
example : ¬ check_0a7041358959_31 20240229 20240228 := by
  unfold check_0a7041358959_31 reached
  decide
example : check_0a7041358959_31 20240229 20240229 ∧ check_0a7041358959_31 20240229 20240301 := by
  unfold check_0a7041358959_31 reached
  decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79f283f17670_38 (published day : Nat) := reached published day
theorem rule_79f283f17670_38 (published d later : Nat) (h : check_79f283f17670_38 published d) (le : d ≤ later) :
    check_79f283f17670_38 published later := reached_later h le
example : ¬ check_79f283f17670_38 20240229 20240228 := by
  unfold check_79f283f17670_38 reached
  decide
example : check_79f283f17670_38 20240229 20240229 ∧ check_79f283f17670_38 20240229 20240301 := by
  unfold check_79f283f17670_38 reached
  decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第八十一条（节选）　本办法自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8d99323e4e3_81 := reached 20090301
theorem rule_f8d99323e4e3_81 (d : Nat) (h : check_f8d99323e4e3_81 d) (later : Nat) (le : d ≤ later) :
    check_f8d99323e4e3_81 later := reached_later h le
example : ¬ check_f8d99323e4e3_81 20090228 ∧ check_f8d99323e4e3_81 20090301 := by
  unfold check_f8d99323e4e3_81 reached
  decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二十五条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97c81e100efc_25 (published day : Nat) := reached published day
theorem rule_97c81e100efc_25 (published d later : Nat) (h : check_97c81e100efc_25 published d) (le : d ≤ later) :
    check_97c81e100efc_25 published later := reached_later h le
example : ¬ check_97c81e100efc_25 20240229 20240228 := by
  unfold check_97c81e100efc_25 reached
  decide
example : check_97c81e100efc_25 20240229 20240229 ∧ check_97c81e100efc_25 20240229 20240301 := by
  unfold check_97c81e100efc_25 reached
  decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十八条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a35c85e95ada_48 := reached 20130101
theorem rule_a35c85e95ada_48 (d : Nat) (h : check_a35c85e95ada_48 d) (later : Nat) (le : d ≤ later) :
    check_a35c85e95ada_48 later := reached_later h le
example : ¬ check_a35c85e95ada_48 20121231 ∧ check_a35c85e95ada_48 20130101 := by
  unfold check_a35c85e95ada_48 reached
  decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第七十一条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b44000a27e24_71 := reached 20100101
theorem rule_b44000a27e24_71 (d : Nat) (h : check_b44000a27e24_71 d) (later : Nat) (le : d ≤ later) :
    check_b44000a27e24_71 later := reached_later h le
example : ¬ check_b44000a27e24_71 20091231 ∧ check_b44000a27e24_71 20100101 := by
  unfold check_b44000a27e24_71 reached
  decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第五十六条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1f0a083c243_56 := reached 20101201
theorem rule_a1f0a083c243_56 (d : Nat) (h : check_a1f0a083c243_56 d) (later : Nat) (le : d ≤ later) :
    check_a1f0a083c243_56 later := reached_later h le
example : ¬ check_a1f0a083c243_56 20101130 ∧ check_a1f0a083c243_56 20101201 := by
  unfold check_a1f0a083c243_56 reached
  decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第四十六条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d8e39b17234_46 := reached 20171201
theorem rule_6d8e39b17234_46 (d : Nat) (h : check_6d8e39b17234_46 d) (later : Nat) (le : d ≤ later) :
    check_6d8e39b17234_46 later := reached_later h le
example : ¬ check_6d8e39b17234_46 20171130 ∧ check_6d8e39b17234_46 20171201 := by
  unfold check_6d8e39b17234_46 reached
  decide

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第四十条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18d6218f977b_40 := reached 20250301
theorem rule_18d6218f977b_40 (d : Nat) (h : check_18d6218f977b_40 d) (later : Nat) (le : d ≤ later) :
    check_18d6218f977b_40 later := reached_later h le
example : ¬ check_18d6218f977b_40 20250228 ∧ check_18d6218f977b_40 20250301 := by
  unfold check_18d6218f977b_40 reached
  decide

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第三十五条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91da483a32ec_35 := reached 20150101
theorem rule_91da483a32ec_35 (d : Nat) (h : check_91da483a32ec_35 d) (later : Nat) (le : d ≤ later) :
    check_91da483a32ec_35 later := reached_later h le
example : ¬ check_91da483a32ec_35 20141231 ∧ check_91da483a32ec_35 20150101 := by
  unfold check_91da483a32ec_35 reached
  decide

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第二十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75da99fbd1ba_23 (published day : Nat) := reached published day
theorem rule_75da99fbd1ba_23 (published d later : Nat) (h : check_75da99fbd1ba_23 published d) (le : d ≤ later) :
    check_75da99fbd1ba_23 published later := reached_later h le
example : ¬ check_75da99fbd1ba_23 20240229 20240228 := by
  unfold check_75da99fbd1ba_23 reached
  decide
example : check_75da99fbd1ba_23 20240229 20240229 ∧ check_75da99fbd1ba_23 20240229 20240301 := by
  unfold check_75da99fbd1ba_23 reached
  decide

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第五十四条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a5819594652_54 := reached 20161001
theorem rule_9a5819594652_54 (d : Nat) (h : check_9a5819594652_54 d) (later : Nat) (le : d ≤ later) :
    check_9a5819594652_54 later := reached_later h le
example : ¬ check_9a5819594652_54 20160930 ∧ check_9a5819594652_54 20161001 := by
  unfold check_9a5819594652_54 reached
  decide

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第四十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc1e5508ad48_45 := reached 20220101
theorem rule_bc1e5508ad48_45 (d : Nat) (h : check_bc1e5508ad48_45 d) (later : Nat) (le : d ≤ later) :
    check_bc1e5508ad48_45 later := reached_later h le
example : ¬ check_bc1e5508ad48_45 20211231 ∧ check_bc1e5508ad48_45 20220101 := by
  unfold check_bc1e5508ad48_45 reached
  decide

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第三十四条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65ecae6791f3_34 := reached 20040501
theorem rule_65ecae6791f3_34 (d : Nat) (h : check_65ecae6791f3_34 d) (later : Nat) (le : d ≤ later) :
    check_65ecae6791f3_34 later := reached_later h le
example : ¬ check_65ecae6791f3_34 20040430 ∧ check_65ecae6791f3_34 20040501 := by
  unfold check_65ecae6791f3_34 reached
  decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第二十二条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f565d27448f3_22 := reached 20020301
theorem rule_f565d27448f3_22 (d : Nat) (h : check_f565d27448f3_22 d) (later : Nat) (le : d ≤ later) :
    check_f565d27448f3_22 later := reached_later h le
example : ¬ check_f565d27448f3_22 20020228 ∧ check_f565d27448f3_22 20020301 := by
  unfold check_f565d27448f3_22 reached
  decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第七十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09bd5585ebde_70 := reached 20170101
theorem rule_09bd5585ebde_70 (d : Nat) (h : check_09bd5585ebde_70 d) (later : Nat) (le : d ≤ later) :
    check_09bd5585ebde_70 later := reached_later h le
example : ¬ check_09bd5585ebde_70 20161231 ∧ check_09bd5585ebde_70 20170101 := by
  unfold check_09bd5585ebde_70 reached
  decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第五十五条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64bbfdf49564_55 := reached 20180901
theorem rule_64bbfdf49564_55 (d : Nat) (h : check_64bbfdf49564_55 d) (later : Nat) (le : d ≤ later) :
    check_64bbfdf49564_55 later := reached_later h le
example : ¬ check_64bbfdf49564_55 20180831 ∧ check_64bbfdf49564_55 20180901 := by
  unfold check_64bbfdf49564_55 reached
  decide

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第三十五条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8020718a9deb_35 := reached 20111001
theorem rule_8020718a9deb_35 (d : Nat) (h : check_8020718a9deb_35 d) (later : Nat) (le : d ≤ later) :
    check_8020718a9deb_35 later := reached_later h le
example : ¬ check_8020718a9deb_35 20110930 ∧ check_8020718a9deb_35 20111001 := by
  unfold check_8020718a9deb_35 reached
  decide

/- 《山东省机动车非法改装治理和噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecc566340c8
原文节选
第八条（节选）　本规定自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41acd6323a87_8 := reached 20220101
theorem rule_41acd6323a87_8 (d : Nat) (h : check_41acd6323a87_8 d) (later : Nat) (le : d ≤ later) :
    check_41acd6323a87_8 later := reached_later h le
example : ¬ check_41acd6323a87_8 20211231 ∧ check_41acd6323a87_8 20220101 := by
  unfold check_41acd6323a87_8 reached
  decide

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第二十五条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73c4da83116c_25 := reached 20060601
theorem rule_73c4da83116c_25 (d : Nat) (h : check_73c4da83116c_25 d) (later : Nat) (le : d ≤ later) :
    check_73c4da83116c_25 later := reached_later h le
example : ¬ check_73c4da83116c_25 20060531 ∧ check_73c4da83116c_25 20060601 := by
  unfold check_73c4da83116c_25 reached
  decide

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第四十条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a2c971c9263_40 := reached 20200801
theorem rule_9a2c971c9263_40 (d : Nat) (h : check_9a2c971c9263_40 d) (later : Nat) (le : d ≤ later) :
    check_9a2c971c9263_40 later := reached_later h le
example : ¬ check_9a2c971c9263_40 20200731 ∧ check_9a2c971c9263_40 20200801 := by
  unfold check_9a2c971c9263_40 reached
  decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十九条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_053f8eff7652_39 := reached 20040501
theorem rule_053f8eff7652_39 (d : Nat) (h : check_053f8eff7652_39 d) (later : Nat) (le : d ≤ later) :
    check_053f8eff7652_39 later := reached_later h le
example : ¬ check_053f8eff7652_39 20040430 ∧ check_053f8eff7652_39 20040501 := by
  unfold check_053f8eff7652_39 reached
  decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第六十条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0962f592862f_60 := reached 20130301
theorem rule_0962f592862f_60 (d : Nat) (h : check_0962f592862f_60 d) (later : Nat) (le : d ≤ later) :
    check_0962f592862f_60 later := reached_later h le
example : ¬ check_0962f592862f_60 20130228 ∧ check_0962f592862f_60 20130301 := by
  unfold check_0962f592862f_60 reached
  decide

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第六十四条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84990a8038d7_64 := reached 20260101
theorem rule_84990a8038d7_64 (d : Nat) (h : check_84990a8038d7_64 d) (later : Nat) (le : d ≤ later) :
    check_84990a8038d7_64 later := reached_later h le
example : ¬ check_84990a8038d7_64 20251231 ∧ check_84990a8038d7_64 20260101 := by
  unfold check_84990a8038d7_64 reached
  decide

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第三十五条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be091daf549b_35 := reached 20051001
theorem rule_be091daf549b_35 (d : Nat) (h : check_be091daf549b_35 d) (later : Nat) (le : d ≤ later) :
    check_be091daf549b_35 later := reached_later h le
example : ¬ check_be091daf549b_35 20050930 ∧ check_be091daf549b_35 20051001 := by
  unfold check_be091daf549b_35 reached
  decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第二十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccd185ade6df_28 := reached 20150101
theorem rule_ccd185ade6df_28 (d : Nat) (h : check_ccd185ade6df_28 d) (later : Nat) (le : d ≤ later) :
    check_ccd185ade6df_28 later := reached_later h le
example : ¬ check_ccd185ade6df_28 20141231 ∧ check_ccd185ade6df_28 20150101 := by
  unfold check_ccd185ade6df_28 reached
  decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五十八条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30cb59a90895_58 := reached 20141001
theorem rule_30cb59a90895_58 (d : Nat) (h : check_30cb59a90895_58 d) (later : Nat) (le : d ≤ later) :
    check_30cb59a90895_58 later := reached_later h le
example : ¬ check_30cb59a90895_58 20140930 ∧ check_30cb59a90895_58 20141001 := by
  unfold check_30cb59a90895_58 reached
  decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第七十九条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8979e7549857_79 := reached 20181201
theorem rule_8979e7549857_79 (d : Nat) (h : check_8979e7549857_79 d) (later : Nat) (le : d ≤ later) :
    check_8979e7549857_79 later := reached_later h le
example : ¬ check_8979e7549857_79 20181130 ∧ check_8979e7549857_79 20181201 := by
  unfold check_8979e7549857_79 reached
  decide

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第四十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2914e3a6f34_48 := reached 20180101
theorem rule_c2914e3a6f34_48 (d : Nat) (h : check_c2914e3a6f34_48 d) (later : Nat) (le : d ≤ later) :
    check_c2914e3a6f34_48 later := reached_later h le
example : ¬ check_c2914e3a6f34_48 20171231 ∧ check_c2914e3a6f34_48 20180101 := by
  unfold check_c2914e3a6f34_48 reached
  decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第五十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be691cf34257_58 := reached 20170101
theorem rule_be691cf34257_58 (d : Nat) (h : check_be691cf34257_58 d) (later : Nat) (le : d ≤ later) :
    check_be691cf34257_58 later := reached_later h le
example : ¬ check_be691cf34257_58 20161231 ∧ check_be691cf34257_58 20170101 := by
  unfold check_be691cf34257_58 reached
  decide

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十七条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5df19917c446_27 := reached 20070901
theorem rule_5df19917c446_27 (d : Nat) (h : check_5df19917c446_27 d) (later : Nat) (le : d ≤ later) :
    check_5df19917c446_27 later := reached_later h le
example : ¬ check_5df19917c446_27 20070831 ∧ check_5df19917c446_27 20070901 := by
  unfold check_5df19917c446_27 reached
  decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第五十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c01ec17fe3ce_56 := reached 20200301
theorem rule_c01ec17fe3ce_56 (d : Nat) (h : check_c01ec17fe3ce_56 d) (later : Nat) (le : d ≤ later) :
    check_c01ec17fe3ce_56 later := reached_later h le
example : ¬ check_c01ec17fe3ce_56 20200229 ∧ check_c01ec17fe3ce_56 20200301 := by
  unfold check_c01ec17fe3ce_56 reached
  decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第四十四条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26f07fd0c6c7_44 := reached 20040101
theorem rule_26f07fd0c6c7_44 (d : Nat) (h : check_26f07fd0c6c7_44 d) (later : Nat) (le : d ≤ later) :
    check_26f07fd0c6c7_44 later := reached_later h le
example : ¬ check_26f07fd0c6c7_44 20031231 ∧ check_26f07fd0c6c7_44 20040101 := by
  unfold check_26f07fd0c6c7_44 reached
  decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第八十二条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ff885f9e29d_82 := reached 20170701
theorem rule_4ff885f9e29d_82 (d : Nat) (h : check_4ff885f9e29d_82 d) (later : Nat) (le : d ≤ later) :
    check_4ff885f9e29d_82 later := reached_later h le
example : ¬ check_4ff885f9e29d_82 20170630 ∧ check_4ff885f9e29d_82 20170701 := by
  unfold check_4ff885f9e29d_82 reached
  decide

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十六条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d5da570eeed_66 := reached 20100401
theorem rule_4d5da570eeed_66 (d : Nat) (h : check_4d5da570eeed_66 d) (later : Nat) (le : d ≤ later) :
    check_4d5da570eeed_66 later := reached_later h le
example : ¬ check_4d5da570eeed_66 20100331 ∧ check_4d5da570eeed_66 20100401 := by
  unfold check_4d5da570eeed_66 reached
  decide

end LocalLaw.Supplement
