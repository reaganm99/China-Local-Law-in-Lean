import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第十四条（节选）　市、县级人民政府及其有关部门应当建立传统戏剧非物质文化遗产代表性传承人的扶持激励机制，
同一记录办理事项核对
-/
def check_16727c12d46f_14 : Rule :=
  ⟨"市、县级人民政府及其有关部门应当", false, .actBuild, "传统戏剧非物质文化遗产代表性传承人的扶持激励机制"⟩
theorem rule_16727c12d46f_14 (e : Evidence) :
    review check_16727c12d46f_14 e = .matched ↔ backed check_16727c12d46f_14 e :=
  matched_iff check_16727c12d46f_14 e
example : tests check_16727c12d46f_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第十三条（节选）　重点管理区内的单位申请养犬登记的，应当提交单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只全身照片、犬只数量清单以及符合本条例第十二条规定条件的相关证明。
同一记录办理事项核对
-/
def check_4695495632b4_13 : Rule :=
  ⟨"重点管理区内的单位申请养犬登记的，应当", false, .actSubmit, "单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只全身照片、犬只数量清单以及符合本条例第十二条规定条件的相关证明"⟩
theorem rule_4695495632b4_13 (e : Evidence) :
    review check_4695495632b4_13 e = .matched ↔ backed check_4695495632b4_13 e :=
  matched_iff check_4695495632b4_13 e
example : tests check_4695495632b4_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四十四条（节选）　起草工作完成后，起草单位主要负责人应当签署意见并加盖单位印章，
同一记录办理事项核对
-/
def check_578ea3df8164_44 : Rule :=
  ⟨"起草工作完成后，起草单位主要负责人应当", false, .actSignOff, "意见并加盖单位印章"⟩
theorem rule_578ea3df8164_44 (e : Evidence) :
    review check_578ea3df8164_44 e = .matched ↔ backed check_578ea3df8164_44 e :=
  matched_iff check_578ea3df8164_44 e
example : tests check_578ea3df8164_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十条（节选）　无审批手续、审批手续不全或者现状与原审批不符的建筑，市、县级人民政府应当组织有关部门进行调查、认定，
同一记录办理事项核对
-/
def check_6e7ba13f4f1d_40 : Rule :=
  ⟨"无审批手续、审批手续不全或者现状与原审批不符的建筑，市、县级人民政府应当", false, .actOrganize, "有关部门进行调查、认定"⟩
theorem rule_6e7ba13f4f1d_40 (e : Evidence) :
    review check_6e7ba13f4f1d_40 e = .matched ↔ backed check_6e7ba13f4f1d_40 e :=
  matched_iff check_6e7ba13f4f1d_40 e
example : tests check_6e7ba13f4f1d_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十三条（节选）　新建城市道路设施量达到二十万平方米，城市桥涵设施量达到二万平方米的，其整体规划设计中应当配备设施维护管理用房，
同一记录办理事项核对
-/
def check_5357dddde63f_13 : Rule :=
  ⟨"新建城市道路设施量达到二十万平方米，城市桥涵设施量达到二万平方米的，其整体规划设计中应当", false, .actEquip, "设施维护管理用房"⟩
theorem rule_5357dddde63f_13 (e : Evidence) :
    review check_5357dddde63f_13 e = .matched ↔ backed check_5357dddde63f_13 e :=
  matched_iff check_5357dddde63f_13 e
example : tests check_5357dddde63f_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第六条（节选）　其他县城城市规划区内的新建、改建、扩建建筑工程禁止设计和使用实心粘土砖，县人民政府还应当制定计划，
同一记录办理事项核对
-/
def check_7c5832d1aa36_6 : Rule :=
  ⟨"其他县城城市规划区内的新建、改建、扩建建筑工程禁止设计和使用实心粘土砖，县人民政府还应当", false, .actMake, "计划"⟩
theorem rule_7c5832d1aa36_6 (e : Evidence) :
    review check_7c5832d1aa36_6 e = .matched ↔ backed check_7c5832d1aa36_6 e :=
  matched_iff check_7c5832d1aa36_6 e
example : tests check_7c5832d1aa36_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第九条（节选）　开垦二十五度以下、五度以上的荒坡地，必须制定水土保持方案，
同一记录办理事项核对
-/
def check_77b68d9072af_9 : Rule :=
  ⟨"开垦二十五度以下、五度以上的荒坡地，必须", false, .actMake, "水土保持方案"⟩
theorem rule_77b68d9072af_9 (e : Evidence) :
    review check_77b68d9072af_9 e = .matched ↔ backed check_77b68d9072af_9 e :=
  matched_iff check_77b68d9072af_9 e
example : tests check_77b68d9072af_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第六条（节选）　特种设备安全监督管理部门以及相关部门、新闻媒体、学校、幼儿园等应当开展电梯安全知识的宣传教育，
同一记录办理事项核对
-/
def check_27b225a0a9f6_6 : Rule :=
  ⟨"特种设备安全监督管理部门以及相关部门、新闻媒体、学校、幼儿园等应当", false, .actCarryOut, "电梯安全知识的宣传教育"⟩
theorem rule_27b225a0a9f6_6 (e : Evidence) :
    review check_27b225a0a9f6_6 e = .matched ↔ backed check_27b225a0a9f6_6 e :=
  matched_iff check_27b225a0a9f6_6 e
example : tests check_27b225a0a9f6_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十一条（节选）　市、县级人民政府应当提供专项经费保障，
同一记录办理事项核对
-/
def check_4c1e339b97ca_31 : Rule :=
  ⟨"市、县级人民政府应当", false, .actSupply, "专项经费保障"⟩
theorem rule_4c1e339b97ca_31 (e : Evidence) :
    review check_4c1e339b97ca_31 e = .matched ↔ backed check_4c1e339b97ca_31 e :=
  matched_iff check_4c1e339b97ca_31 e
example : tests check_4c1e339b97ca_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十四条（节选）　市、县水行政主管部门应当执行省际边界河道工程审批程序，
同一记录办理事项核对
-/
def check_2870ed6439a8_24 : Rule :=
  ⟨"市、县水行政主管部门应当", false, .actExecute, "省际边界河道工程审批程序"⟩
theorem rule_2870ed6439a8_24 (e : Evidence) :
    review check_2870ed6439a8_24 e = .matched ↔ backed check_2870ed6439a8_24 e :=
  matched_iff check_2870ed6439a8_24 e
example : tests check_2870ed6439a8_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
