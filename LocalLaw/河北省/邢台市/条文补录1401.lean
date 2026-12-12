import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十三条（节选）　传统村落保护规划区内新建、修缮和改造等建设活动，应当符合传统村落保护发展规划，
规划方案核对
-/
def check_4c5890a747ac_13 : Rule := ⟨.planning, "传统村落保护规划区内新建、修缮和改造等建设活动，", "符合", "传统村落保护发展规划", []⟩
theorem rule_4c5890a747ac_13 (e : Evidence) :
    review check_4c5890a747ac_13 e = .unmet ↔ gap check_4c5890a747ac_13 e :=
  gap_iff check_4c5890a747ac_13 e
example : tests check_4c5890a747ac_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十八条（节选）　在传统村落建设控制区内新建、改建、扩建、重建、修缮和外装修、外装饰建筑物、构筑物，应当符合传统村落保护规划要求，
规划方案核对
-/
def check_4c5890a747ac_18 : Rule := ⟨.planning, "在传统村落建设控制区内新建、改建、扩建、重建、修缮和外装修、外装饰建筑物、构筑物，", "符合", "传统村落保护规划要求", []⟩
theorem rule_4c5890a747ac_18 (e : Evidence) :
    review check_4c5890a747ac_18 e = .unmet ↔ gap check_4c5890a747ac_18 e :=
  gap_iff check_4c5890a747ac_18 e
example : tests check_4c5890a747ac_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第八条（节选）　住宅小区的业主、物业使用人应当遵守消防法律、法规和有关消防安全规定，
规定要求核对
-/
def check_7ea45063f623_8 : Rule := ⟨.provisions, "住宅小区的业主、物业使用人", "遵守", "消防法律、法规和有关消防安全规定", []⟩
theorem rule_7ea45063f623_8 (e : Evidence) :
    review check_7ea45063f623_8 e = .unmet ↔ gap check_7ea45063f623_8 e :=
  gap_iff check_7ea45063f623_8 e
example : tests check_7ea45063f623_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十四条（节选）　在历史文化名镇、名村、街区建设控制地带内进行新建、扩建、改建活动的，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_30d470be526d_24 : Rule := ⟨.provisions, "在历史文化名镇、名村、街区建设控制地带内进行新建、扩建、改建活动的，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_30d470be526d_24 (e : Evidence) :
    review check_30d470be526d_24 e = .unmet ↔ gap check_30d470be526d_24 e :=
  gap_iff check_30d470be526d_24 e
example : tests check_30d470be526d_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十四条（节选）　热源单位排放污染物的应当符合国家和地方污染物排放标准，
标准规范核对
-/
def check_80c65d310abd_24 : Rule := ⟨.technical, "热源单位排放污染物的", "符合", "国家和地方污染物排放标准", []⟩
theorem rule_80c65d310abd_24 (e : Evidence) :
    review check_80c65d310abd_24 e = .unmet ↔ gap check_80c65d310abd_24 e :=
  gap_iff check_80c65d310abd_24 e
example : tests check_80c65d310abd_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第八条（节选）　城镇供水水质应当符合国家相应标准。
标准规范核对
-/
def check_70730fdfe497_8 : Rule := ⟨.technical, "城镇供水水质", "符合", "国家相应标准", []⟩
theorem rule_70730fdfe497_8 (e : Evidence) :
    review check_70730fdfe497_8 e = .unmet ↔ gap check_70730fdfe497_8 e :=
  gap_iff check_70730fdfe497_8 e
example : tests check_70730fdfe497_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十五条（节选）　在工业遗产保护范围和建设控制地带内实施建设工程的，必须符合工业遗产保护与利用专项规划的要求，
规划方案核对
-/
def check_fe9b8ebaac3c_25 : Rule := ⟨.planning, "在工业遗产保护范围和建设控制地带内实施建设工程的，", "符合", "工业遗产保护与利用专项规划的要求", []⟩
theorem rule_fe9b8ebaac3c_25 (e : Evidence) :
    review check_fe9b8ebaac3c_25 e = .unmet ↔ gap check_fe9b8ebaac3c_25 e :=
  gap_iff check_fe9b8ebaac3c_25 e
example : tests check_fe9b8ebaac3c_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三十一条（节选）　工业遗产的利用，应当符合工业遗产保护与利用专项规划，
规划方案核对
-/
def check_fe9b8ebaac3c_31 : Rule := ⟨.planning, "工业遗产的利用，", "符合", "工业遗产保护与利用专项规划", []⟩
theorem rule_fe9b8ebaac3c_31 (e : Evidence) :
    review check_fe9b8ebaac3c_31 e = .unmet ↔ gap check_fe9b8ebaac3c_31 e :=
  gap_iff check_fe9b8ebaac3c_31 e
example : tests check_fe9b8ebaac3c_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第四条（节选）　政务服务应当遵循依法诚信、公开公正、廉洁规范、便民高效的原则，
并列原则核对
-/
def check_f181d0377f91_4 : Rule := ⟨.principles, "政务服务", "遵循", "依法诚信", ["公开公正", "廉洁规范", "便民高效"]⟩
theorem rule_f181d0377f91_4 (e : Evidence) :
    review check_f181d0377f91_4 e = .unmet ↔ gap check_f181d0377f91_4 e :=
  gap_iff check_f181d0377f91_4 e
example : tests check_f181d0377f91_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第八条（节选）　编制政务服务事项基本目录应当遵循依法依规、数据同源、动态更新、联动管理、利企便民的原则。
并列原则核对
-/
def check_f181d0377f91_8 : Rule := ⟨.principles, "编制政务服务事项基本目录", "遵循", "依法依规", ["数据同源", "动态更新", "联动管理", "利企便民"]⟩
theorem rule_f181d0377f91_8 (e : Evidence) :
    review check_f181d0377f91_8 e = .unmet ↔ gap check_f181d0377f91_8 e :=
  gap_iff check_f181d0377f91_8 e
example : tests check_f181d0377f91_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第三条（节选）　百泉泉域水资源保护应当坚持统筹规划、系统治理、综合施策、节水优先、合理利用的原则，
并列原则核对
-/
def check_256c269c871b_3 : Rule := ⟨.principles, "百泉泉域水资源保护", "坚持", "统筹规划", ["系统治理", "综合施策", "节水优先", "合理利用"]⟩
theorem rule_256c269c871b_3 (e : Evidence) :
    review check_256c269c871b_3 e = .unmet ↔ gap check_256c269c871b_3 e :=
  gap_iff check_256c269c871b_3 e
example : tests check_256c269c871b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
