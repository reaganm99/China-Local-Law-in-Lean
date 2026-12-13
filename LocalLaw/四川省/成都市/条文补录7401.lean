import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第九条（节选）　具体管理办法按照国务院的规定办理。
明列依据与办理记录核对
-/
def check_6c9af649edd1_9 : Rule :=
  ⟨"具体管理办法", .record, .rule, "按照国务院的规定", "办理"⟩
theorem rule_6c9af649edd1_9 (e : Evidence) :
    review check_6c9af649edd1_9 e = .matched ↔ confirmed check_6c9af649edd1_9 e :=
  matched_iff check_6c9af649edd1_9 e
example : tests check_6c9af649edd1_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十九条（节选）　产品质量检验所需费用，按国家和《四川省产品质量监督管理条例》有关规定执行。
明列依据与办理记录核对
-/
def check_6c9af649edd1_19 : Rule :=
  ⟨"产品质量检验所需费用，", .record, .rule, "按国家和《四川省产品质量监督管理条例》有关规定", "执行"⟩
theorem rule_6c9af649edd1_19 (e : Evidence) :
    review check_6c9af649edd1_19 e = .matched ↔ confirmed check_6c9af649edd1_19 e :=
  matched_iff check_6c9af649edd1_19 e
example : tests check_6c9af649edd1_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十九条（节选）　节约用水管理、水资源管理、饮用水水源保护按照相关领域法律、法规规定执行。
明列依据与办理记录核对
-/
def check_2b41c3236617_39 : Rule :=
  ⟨"节约用水管理、水资源管理、饮用水水源保护", .record, .rule, "按照相关领域法律、法规规定", "执行"⟩
theorem rule_2b41c3236617_39 (e : Evidence) :
    review check_2b41c3236617_39 e = .matched ↔ confirmed check_2b41c3236617_39 e :=
  matched_iff check_2b41c3236617_39 e
example : tests check_2b41c3236617_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第七条（节选）　对在履行律师社会责任、依法保障律师执业、促进律师业发展工作中有突出贡献的单位和个人，按照规定给予表扬、奖励。
明列依据与办理记录核对
-/
def check_ec88b77a0d40_7 : Rule :=
  ⟨"对在履行律师社会责任、依法保障律师执业、促进律师业发展工作中有突出贡献的单位和个人，", .record, .rule, "按照规定", "给予表扬、奖励"⟩
theorem rule_ec88b77a0d40_7 (e : Evidence) :
    review check_ec88b77a0d40_7 e = .matched ↔ confirmed check_ec88b77a0d40_7 e :=
  matched_iff check_ec88b77a0d40_7 e
example : tests check_ec88b77a0d40_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第三十二条（节选）　政府投资兴办的养老机构由价格主管部门和民政部门按照有关规定核定服务收费项目和标准。
明列依据与办理记录核对
-/
def check_f429f881d0e9_32 : Rule :=
  ⟨"政府投资兴办的养老机构由价格主管部门和民政部门", .record, .rule, "按照有关规定", "核定服务收费项目和标准"⟩
theorem rule_f429f881d0e9_32 (e : Evidence) :
    review check_f429f881d0e9_32 e = .matched ↔ confirmed check_f429f881d0e9_32 e :=
  matched_iff check_f429f881d0e9_32 e
example : tests check_f429f881d0e9_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第四十七条（节选）　对养老机构的税收优惠按国家有关规定执行。
明列依据与办理记录核对
-/
def check_f429f881d0e9_47 : Rule :=
  ⟨"对养老机构的税收优惠", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_f429f881d0e9_47 (e : Evidence) :
    review check_f429f881d0e9_47 e = .matched ↔ confirmed check_f429f881d0e9_47 e :=
  matched_iff check_f429f881d0e9_47 e
example : tests check_f429f881d0e9_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十七条（节选）　符合条件的城市更新项目，按照国家和四川省有关规定，享受行政事业性收费减免和税收优惠政策。
明列依据与办理记录核对
-/
def check_8b551e7085db_37 : Rule :=
  ⟨"符合条件的城市更新项目，", .record, .rule, "按照国家和四川省有关规定", "享受行政事业性收费减免和税收优惠政策"⟩
theorem rule_8b551e7085db_37 (e : Evidence) :
    review check_8b551e7085db_37 e = .matched ↔ confirmed check_8b551e7085db_37 e :=
  matched_iff check_8b551e7085db_37 e
example : tests check_8b551e7085db_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十四条（节选）　排水户应当按照要求建设相应的沉淀池、隔油池、格栅井、残渣过滤池等污水预处理设施和水质水量监测设备，
明列依据与办理记录核对
-/
def check_c61c57343173_24 : Rule :=
  ⟨"排水户", .duty, .requirement, "按照要求", "建设相应的沉淀池、隔油池、格栅井、残渣过滤池等污水预处理设施和水质水量监测设备"⟩
theorem rule_c61c57343173_24 (e : Evidence) :
    review check_c61c57343173_24 e = .matched ↔ confirmed check_c61c57343173_24 e :=
  matched_iff check_c61c57343173_24 e
example : tests check_c61c57343173_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十二条（节选）　同境外宗教界交往，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_6703b884312d_12 : Rule :=
  ⟨"同境外宗教界交往，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_6703b884312d_12 (e : Evidence) :
    review check_6703b884312d_12 e = .matched ↔ confirmed check_6703b884312d_12 e :=
  matched_iff check_6703b884312d_12 e
example : tests check_6703b884312d_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四条（节选）　本市户外广告和招牌设置、建筑垃圾处置、建设施工现场管理、园林绿化管理、扬尘治理等事项，按照相关法律、法规和规章规定执行。
明列依据与办理记录核对
-/
def check_20990d653258_4 : Rule :=
  ⟨"本市户外广告和招牌设置、建筑垃圾处置、建设施工现场管理、园林绿化管理、扬尘治理等事项，", .record, .rule, "按照相关法律、法规和规章规定", "执行"⟩
theorem rule_20990d653258_4 (e : Evidence) :
    review check_20990d653258_4 e = .matched ↔ confirmed check_20990d653258_4 e :=
  matched_iff check_20990d653258_4 e
example : tests check_20990d653258_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第十二条（节选）　具体收取范围和标准，按照国家和四川省有关规定执行，
明列依据与办理记录核对
-/
def check_188a14e6b874_12 : Rule :=
  ⟨"具体收取范围和标准，", .record, .rule, "按照国家和四川省有关规定", "执行"⟩
theorem rule_188a14e6b874_12 (e : Evidence) :
    review check_188a14e6b874_12 e = .matched ↔ confirmed check_188a14e6b874_12 e :=
  matched_iff check_188a14e6b874_12 e
example : tests check_188a14e6b874_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第十五条（节选）　文化、广播电视、新闻出版等行政管理部门应当根据法制宣传教育年度计划，开展法制宣传教育，
明列依据与办理记录核对
-/
def check_f7b7ac4345d5_15 : Rule :=
  ⟨"文化、广播电视、新闻出版等行政管理部门", .duty, .plan, "根据法制宣传教育年度计划", "开展法制宣传教育"⟩
theorem rule_f7b7ac4345d5_15 (e : Evidence) :
    review check_f7b7ac4345d5_15 e = .matched ↔ confirmed check_f7b7ac4345d5_15 e :=
  matched_iff check_f7b7ac4345d5_15 e
example : tests check_f7b7ac4345d5_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十六条（节选）　电动交通工具充电设施的使用人应当按照充电设施使用要求规范操作，
明列依据与办理记录核对
-/
def check_1fe73089caaf_26 : Rule :=
  ⟨"电动交通工具充电设施的使用人", .duty, .requirement, "按照充电设施使用要求", "规范操作"⟩
theorem rule_1fe73089caaf_26 (e : Evidence) :
    review check_1fe73089caaf_26 e = .matched ↔ confirmed check_1fe73089caaf_26 e :=
  matched_iff check_1fe73089caaf_26 e
example : tests check_1fe73089caaf_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十二条（节选）　当事方无约定且本单位无规定的，按照法定标准执行。
明列依据与办理记录核对
-/
def check_dc9e860d555c_32 : Rule :=
  ⟨"当事方无约定且本单位无规定的，", .record, .standard, "按照法定标准", "执行"⟩
theorem rule_dc9e860d555c_32 (e : Evidence) :
    review check_dc9e860d555c_32 e = .matched ↔ confirmed check_dc9e860d555c_32 e :=
  matched_iff check_dc9e860d555c_32 e
example : tests check_dc9e860d555c_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第二十五条（节选）　绿色建筑标识遵循自愿申报原则，其认定程序和标准按照国家、四川省和本市有关规定执行。
明列依据与办理记录核对
-/
def check_f0914e60044f_25 : Rule :=
  ⟨"绿色建筑标识遵循自愿申报原则，其认定程序和标准", .record, .rule, "按照国家、四川省和本市有关规定", "执行"⟩
theorem rule_f0914e60044f_25 (e : Evidence) :
    review check_f0914e60044f_25 e = .matched ↔ confirmed check_f0914e60044f_25 e :=
  matched_iff check_f0914e60044f_25 e
example : tests check_f0914e60044f_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十五条（节选）　本市职业院校师生比按不低于相应普通院校标准，核定教职工编制数，
明列依据与办理记录核对
-/
def check_76cf1a8fa0d1_25 : Rule :=
  ⟨"本市职业院校师生比", .record, .standard, "按不低于相应普通院校标准", "核定教职工编制数"⟩
theorem rule_76cf1a8fa0d1_25 (e : Evidence) :
    review check_76cf1a8fa0d1_25 e = .matched ↔ confirmed check_76cf1a8fa0d1_25 e :=
  matched_iff check_76cf1a8fa0d1_25 e
example : tests check_76cf1a8fa0d1_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
