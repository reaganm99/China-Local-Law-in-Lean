import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十六条（节选）　对备案的试点企业从境外入区以及从特殊监管区非试点企业进口的应检物，按照一般进口程序实施管理，
明列依据与办理记录核对
-/
def check_7fc69fc23cde_36 : Rule :=
  ⟨"对备案的试点企业从境外入区以及从特殊监管区非试点企业进口的应检物，", .record, .process, "按照一般进口程序", "实施管理"⟩
theorem rule_7fc69fc23cde_36 (e : Evidence) :
    review check_7fc69fc23cde_36 e = .matched ↔ confirmed check_7fc69fc23cde_36 e :=
  matched_iff check_7fc69fc23cde_36 e
example : tests check_7fc69fc23cde_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十五条（节选）　根据省人民代表大会及其常务委员会的工作需要，听取省人民政府有关部门和省高级人民法院、省人民检察院的工作情况汇报。
实际情况和需要核对
-/
def check_e2fabd448f96_25 : Rule :=
  ⟨"", .record, .need, "根据省人民代表大会及其常务委员会的工作需要", "听取省人民政府有关部门和省高级人民法院、省人民检察院的工作情况汇报"⟩
theorem rule_e2fabd448f96_25 (e : Evidence) :
    review check_e2fabd448f96_25 e = .matched ↔ confirmed check_e2fabd448f96_25 e :=
  matched_iff check_e2fabd448f96_25 e
example : tests check_e2fabd448f96_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十六条（节选）　根据省人民代表大会常务委员会的工作要求，联系安排代表视察和参加检查活动。
明列依据与办理记录核对
-/
def check_e2fabd448f96_26 : Rule :=
  ⟨"", .record, .requirement, "根据省人民代表大会常务委员会的工作要求", "联系安排代表视察和参加检查活动"⟩
theorem rule_e2fabd448f96_26 (e : Evidence) :
    review check_e2fabd448f96_26 e = .matched ↔ confirmed check_e2fabd448f96_26 e :=
  matched_iff check_e2fabd448f96_26 e
example : tests check_e2fabd448f96_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二条（节选）　省人民代表大会常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_4ed353778875_2 : Rule :=
  ⟨"省人民代表大会常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_4ed353778875_2 (e : Evidence) :
    review check_4ed353778875_2 e = .matched ↔ confirmed check_4ed353778875_2 e :=
  matched_iff check_4ed353778875_2 e
example : tests check_4ed353778875_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十五条（节选）　常务委员会听取省人民政府重大决策出台前的报告，按照有关规定执行。
明列依据与办理记录核对
-/
def check_4ed353778875_35 : Rule :=
  ⟨"常务委员会听取省人民政府重大决策出台前的报告，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_4ed353778875_35 (e : Evidence) :
    review check_4ed353778875_35 e = .matched ↔ confirmed check_4ed353778875_35 e :=
  matched_iff check_4ed353778875_35 e
example : tests check_4ed353778875_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第六条（节选）　政务服务管理部门统筹本行政区域内政务服务便利化工作，其他有关部门按照各自职责做好政务服务便利化工作。
明列依据与办理记录核对
-/
def check_7f9882335c0b_6 : Rule :=
  ⟨"政务服务管理部门统筹本行政区域内政务服务便利化工作，其他有关部门", .record, .division, "按照各自职责", "做好政务服务便利化工作"⟩
theorem rule_7f9882335c0b_6 (e : Evidence) :
    review check_7f9882335c0b_6 e = .matched ↔ confirmed check_7f9882335c0b_6 e :=
  matched_iff check_7f9882335c0b_6 e
example : tests check_7f9882335c0b_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十三条（节选）　省、苏州市人民政府及其有关部门可以根据示范区建设实际，依法将有关管理权限授权或者委托执委会、吴江区人民政府及其有关部门行使。
明列依据与可选行为核对
-/
def check_49cd1e9671ef_13 : Rule :=
  ⟨"省、苏州市人民政府及其有关部门", .option, .circumstance, "根据示范区建设实际", "依法将有关管理权限授权或者委托执委会、吴江区人民政府及其有关部门行使"⟩
theorem rule_49cd1e9671ef_13 (e : Evidence) :
    review check_49cd1e9671ef_13 e = .matched ↔ confirmed check_49cd1e9671ef_13 e :=
  matched_iff check_49cd1e9671ef_13 e
example : tests check_49cd1e9671ef_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十条（节选）　示范区国土空间总体规划按照行政区划管辖权限纳入本省国土空间规划，建立规划实施的动态监测、定期评估和及时维护制度，
明列依据与办理记录核对
-/
def check_49cd1e9671ef_20 : Rule :=
  ⟨"示范区国土空间总体规划", .record, .plan, "按照行政区划管辖权限纳入本省国土空间规划", "建立规划实施的动态监测、定期评估和及时维护制度"⟩
theorem rule_49cd1e9671ef_20 (e : Evidence) :
    review check_49cd1e9671ef_20 e = .matched ↔ confirmed check_49cd1e9671ef_20 e :=
  matched_iff check_49cd1e9671ef_20 e
example : tests check_49cd1e9671ef_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五十八条（节选）　吴江区人民政府及其有关部门可以根据示范区一体化高质量发展的需要，在法定范围内对相关行政裁量权基准适用的条件、种类、幅度、时限等予以合理细化量化。
明列依据与可选行为核对
-/
def check_49cd1e9671ef_58 : Rule :=
  ⟨"吴江区人民政府及其有关部门", .option, .need, "根据示范区一体化高质量发展的需要", "在法定范围内对相关行政裁量权基准适用的条件、种类、幅度、时限等予以合理细化量化"⟩
theorem rule_49cd1e9671ef_58 (e : Evidence) :
    review check_49cd1e9671ef_58 e = .matched ↔ confirmed check_49cd1e9671ef_58 e :=
  matched_iff check_49cd1e9671ef_58 e
example : tests check_49cd1e9671ef_58 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第十四条（节选）　义务栽植林木的采伐和更新，按照《中华人民共和国森林法》和《城市绿化条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_b451e5b27fff_14 : Rule :=
  ⟨"义务栽植林木的采伐和更新，", .record, .rule, "按照《中华人民共和国森林法》和《城市绿化条例》的有关规定", "执行"⟩
theorem rule_b451e5b27fff_14 (e : Evidence) :
    review check_b451e5b27fff_14 e = .matched ↔ confirmed check_b451e5b27fff_14 e :=
  matched_iff check_b451e5b27fff_14 e
example : tests check_b451e5b27fff_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十二条（节选）　对技术含量低、严重污染环境的内河机动船舶及其设备、设施，依照国家和省人民政府的规定，实行限制航区和限期淘汰制度。
明列依据与办理记录核对
-/
def check_7881c7da7e2e_22 : Rule :=
  ⟨"对技术含量低、严重污染环境的内河机动船舶及其设备、设施，", .record, .rule, "依照国家和省人民政府的规定", "实行限制航区和限期淘汰制度"⟩
theorem rule_7881c7da7e2e_22 (e : Evidence) :
    review check_7881c7da7e2e_22 e = .matched ↔ confirmed check_7881c7da7e2e_22 e :=
  matched_iff check_7881c7da7e2e_22 e
example : tests check_7881c7da7e2e_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二条（节选）　以其他方式承包取得的土地承包经营权的保护，按照《中华人民共和国农村土地承包法》的规定执行。
明列依据与办理记录核对
-/
def check_39d80c234802_2 : Rule :=
  ⟨"以其他方式承包取得的土地承包经营权的保护，", .record, .rule, "按照《中华人民共和国农村土地承包法》的规定", "执行"⟩
theorem rule_39d80c234802_2 (e : Evidence) :
    review check_39d80c234802_2 e = .matched ↔ confirmed check_39d80c234802_2 e :=
  matched_iff check_39d80c234802_2 e
example : tests check_39d80c234802_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第二十条（节选）　农民专业合作社根据发展需要，在自愿基础上依法设立或者加入农民专业合作社联合社。
实际情况和需要核对
-/
def check_fdf7ffda665f_20 : Rule :=
  ⟨"农民专业合作社", .record, .need, "根据发展需要", "在自愿基础上依法设立或者加入农民专业合作社联合社"⟩
theorem rule_fdf7ffda665f_20 (e : Evidence) :
    review check_fdf7ffda665f_20 e = .matched ↔ confirmed check_fdf7ffda665f_20 e :=
  matched_iff check_fdf7ffda665f_20 e
example : tests check_fdf7ffda665f_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三十二条（节选）　农民专业合作社根据规定享受税收、有关行政事业性收费减免的优惠政策。
明列依据与办理记录核对
-/
def check_fdf7ffda665f_32 : Rule :=
  ⟨"农民专业合作社", .record, .rule, "根据规定", "享受税收、有关行政事业性收费减免的优惠政策"⟩
theorem rule_fdf7ffda665f_32 (e : Evidence) :
    review check_fdf7ffda665f_32 e = .matched ↔ confirmed check_fdf7ffda665f_32 e :=
  matched_iff check_fdf7ffda665f_32 e
example : tests check_fdf7ffda665f_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十七条（节选）　列入立法规划、立法计划的地方性法规，一般由省人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_b6c8d2f959a6_17 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规，一般由省人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_b6c8d2f959a6_17 (e : Evidence) :
    review check_b6c8d2f959a6_17 e = .matched ↔ confirmed check_b6c8d2f959a6_17 e :=
  matched_iff check_b6c8d2f959a6_17 e
example : tests check_b6c8d2f959a6_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十四条（节选）　逾期不支付的，按照应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金。
明列依据与办理记录核对
-/
def check_8878110c6bcf_54 : Rule :=
  ⟨"逾期不支付的，", .record, .standard, "按照应付金额百分之五十以上百分之一百以下的标准", "向劳动者加付赔偿金"⟩
theorem rule_8878110c6bcf_54 (e : Evidence) :
    review check_8878110c6bcf_54 e = .matched ↔ confirmed check_8878110c6bcf_54 e :=
  matched_iff check_8878110c6bcf_54 e
example : tests check_8878110c6bcf_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二十七条（节选）　人大常委会任命的国家机关工作人员，依照《江苏省实施宪法宣誓制度办法》的规定进行宪法宣誓。
明列依据与办理记录核对
-/
def check_b945cfbd49e3_27 : Rule :=
  ⟨"人大常委会任命的国家机关工作人员，", .record, .rule, "依照《江苏省实施宪法宣誓制度办法》的规定", "进行宪法宣誓"⟩
theorem rule_b945cfbd49e3_27 (e : Evidence) :
    review check_b945cfbd49e3_27 e = .matched ↔ confirmed check_b945cfbd49e3_27 e :=
  matched_iff check_b945cfbd49e3_27 e
example : tests check_b945cfbd49e3_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第五条（节选）　省、设区的市、县（市、区）人才工作、发展改革、教育、科技、财政、人力资源社会保障、民政、文化和旅游、统计、新闻出版等部门，按照各自职责做好哲学社会科学促进相关工作。
明列依据与办理记录核对
-/
def check_2d0a2d9c3018_5 : Rule :=
  ⟨"省、设区的市、县（市、区）人才工作、发展改革、教育、科技、财政、人力资源社会保障、民政、文化和旅游、统计、新闻出版等部门，", .record, .division, "按照各自职责", "做好哲学社会科学促进相关工作"⟩
theorem rule_2d0a2d9c3018_5 (e : Evidence) :
    review check_2d0a2d9c3018_5 e = .matched ↔ confirmed check_2d0a2d9c3018_5 e :=
  matched_iff check_2d0a2d9c3018_5 e
example : tests check_2d0a2d9c3018_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十三条（节选）　涉及到房地产转让的，按照房地产转让相关法律、法规的规定办理房地产转让手续。
明列依据与办理记录核对
-/
def check_9ab3ca9b6267_53 : Rule :=
  ⟨"涉及到房地产转让的，", .record, .rule, "按照房地产转让相关法律、法规的规定", "办理房地产转让手续"⟩
theorem rule_9ab3ca9b6267_53 (e : Evidence) :
    review check_9ab3ca9b6267_53 e = .matched ↔ confirmed check_9ab3ca9b6267_53 e :=
  matched_iff check_9ab3ca9b6267_53 e
example : tests check_9ab3ca9b6267_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十五条（节选）　新建居民住宅供水设施按照一户一表、水表出户的要求进行设计和建设。
明列依据与办理记录核对
-/
def check_447d787a3cf1_15 : Rule :=
  ⟨"新建居民住宅供水设施", .record, .requirement, "按照一户一表、水表出户的要求", "进行设计和建设"⟩
theorem rule_447d787a3cf1_15 (e : Evidence) :
    review check_447d787a3cf1_15 e = .matched ↔ confirmed check_447d787a3cf1_15 e :=
  matched_iff check_447d787a3cf1_15 e
example : tests check_447d787a3cf1_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第七条（节选）　城市总体规划、镇总体规划以及乡规划和村庄规划的编制，应当依据国民经济和社会发展规划，并与土地利用总体规划相衔接，
明列依据与办理记录核对
-/
def check_29cc7912d1b1_7 : Rule :=
  ⟨"城市总体规划、镇总体规划以及乡规划和村庄规划的编制，", .duty, .plan, "依据国民经济和社会发展规划", "并与土地利用总体规划相衔接"⟩
theorem rule_29cc7912d1b1_7 (e : Evidence) :
    review check_29cc7912d1b1_7 e = .matched ↔ confirmed check_29cc7912d1b1_7 e :=
  matched_iff check_29cc7912d1b1_7 e
example : tests check_29cc7912d1b1_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十条（节选）　沿街和公共广场周围建（构）筑物内的经营者应当按照市容环卫责任要求履行相应责任，
明列依据与办理记录核对
-/
def check_1761c1f1f33c_20 : Rule :=
  ⟨"沿街和公共广场周围建（构）筑物内的经营者", .duty, .requirement, "按照市容环卫责任要求", "履行相应责任"⟩
theorem rule_1761c1f1f33c_20 (e : Evidence) :
    review check_1761c1f1f33c_20 e = .matched ↔ confirmed check_1761c1f1f33c_20 e :=
  matched_iff check_1761c1f1f33c_20 e
example : tests check_1761c1f1f33c_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第五十一条（节选）　省、设区的市城市管理主管部门应当按照系统完备、结构优化、层次合理、协调配套的要求，会同其他有关部门依法制定完善适应城市管理精细化要求的市容环卫管理标准、技术规范。
明列依据与办理记录核对
-/
def check_1761c1f1f33c_51 : Rule :=
  ⟨"省、设区的市城市管理主管部门", .duty, .requirement, "按照系统完备、结构优化、层次合理、协调配套的要求", "会同其他有关部门依法制定完善适应城市管理精细化要求的市容环卫管理标准、技术规范"⟩
theorem rule_1761c1f1f33c_51 (e : Evidence) :
    review check_1761c1f1f33c_51 e = .matched ↔ confirmed check_1761c1f1f33c_51 e :=
  matched_iff check_1761c1f1f33c_51 e
example : tests check_1761c1f1f33c_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十二条（节选）　地方各级人民政府按照规定组织实施预防接种，
明列依据与办理记录核对
-/
def check_2393661c19f3_12 : Rule :=
  ⟨"地方各级人民政府", .record, .rule, "按照规定", "组织实施预防接种"⟩
theorem rule_2393661c19f3_12 (e : Evidence) :
    review check_2393661c19f3_12 e = .matched ↔ confirmed check_2393661c19f3_12 e :=
  matched_iff check_2393661c19f3_12 e
example : tests check_2393661c19f3_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第六条（节选）　县级以上地方人民政府科学技术部门对农业技术推广工作进行指导，其他有关部门按照各自职责做好农业技术推广的有关工作。
明列依据与办理记录核对
-/
def check_ca67efd60384_6 : Rule :=
  ⟨"县级以上地方人民政府科学技术部门对农业技术推广工作进行指导，其他有关部门", .record, .division, "按照各自职责", "做好农业技术推广的有关工作"⟩
theorem rule_ca67efd60384_6 (e : Evidence) :
    review check_ca67efd60384_6 e = .matched ↔ confirmed check_ca67efd60384_6 e :=
  matched_iff check_ca67efd60384_6 e
example : tests check_ca67efd60384_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十九条（节选）　用人单位专职工会主席、副主席及其他专职工会工作人员的待遇按照国家和地方有关规定执行。
明列依据与办理记录核对
-/
def check_7c677d2a6b44_29 : Rule :=
  ⟨"用人单位专职工会主席、副主席及其他专职工会工作人员的待遇", .record, .rule, "按照国家和地方有关规定", "执行"⟩
theorem rule_7c677d2a6b44_29 (e : Evidence) :
    review check_7c677d2a6b44_29 e = .matched ↔ confirmed check_7c677d2a6b44_29 e :=
  matched_iff check_7c677d2a6b44_29 e
example : tests check_7c677d2a6b44_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十条（节选）　村民委员会成员实行任期和离任经济责任审计，审计事项依照《中华人民共和国村民委员会组织法》的规定执行。
明列依据与办理记录核对
-/
def check_390bd60ff713_30 : Rule :=
  ⟨"村民委员会成员实行任期和离任经济责任审计，审计事项", .record, .rule, "依照《中华人民共和国村民委员会组织法》的规定", "执行"⟩
theorem rule_390bd60ff713_30 (e : Evidence) :
    review check_390bd60ff713_30 e = .matched ↔ confirmed check_390bd60ff713_30 e :=
  matched_iff check_390bd60ff713_30 e
example : tests check_390bd60ff713_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第六条（节选）　广告行业组织依照法律、法规和章程的规定，制定行业规范，
明列依据与办理记录核对
-/
def check_48cf6f57df5d_6 : Rule :=
  ⟨"广告行业组织", .record, .rule, "依照法律、法规和章程的规定", "制定行业规范"⟩
theorem rule_48cf6f57df5d_6 (e : Evidence) :
    review check_48cf6f57df5d_6 e = .matched ↔ confirmed check_48cf6f57df5d_6 e :=
  matched_iff check_48cf6f57df5d_6 e
example : tests check_48cf6f57df5d_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第十四条（节选）　县级以上地方人民政府发展改革部门和其他相关部门依据各自职责，对强制回收的产品或者包装物回收情况依法进行监督检查。
明列依据与办理记录核对
-/
def check_e3de8dab7a2d_14 : Rule :=
  ⟨"县级以上地方人民政府发展改革部门和其他相关部门", .record, .division, "依据各自职责", "对强制回收的产品或者包装物回收情况依法进行监督检查"⟩
theorem rule_e3de8dab7a2d_14 (e : Evidence) :
    review check_e3de8dab7a2d_14 e = .matched ↔ confirmed check_e3de8dab7a2d_14 e :=
  matched_iff check_e3de8dab7a2d_14 e
example : tests check_e3de8dab7a2d_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第十九条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_1baaeea07f40_19 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_1baaeea07f40_19 (e : Evidence) :
    review check_1baaeea07f40_19 e = .matched ↔ confirmed check_1baaeea07f40_19 e :=
  matched_iff check_1baaeea07f40_19 e
example : tests check_1baaeea07f40_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十三条（节选）　收费公路经营管理者应当按照相关行业管理部门的要求，对服务区的各种设施进行维护，
明列依据与办理记录核对
-/
def check_1fe930c4113d_43 : Rule :=
  ⟨"收费公路经营管理者", .duty, .requirement, "按照相关行业管理部门的要求", "对服务区的各种设施进行维护"⟩
theorem rule_1fe930c4113d_43 (e : Evidence) :
    review check_1fe930c4113d_43 e = .matched ↔ confirmed check_1fe930c4113d_43 e :=
  matched_iff check_1fe930c4113d_43 e
example : tests check_1fe930c4113d_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第十六条（节选）　兼职督学因参加教育督导工作产生的交通、食宿、劳务等费用，按照规定纳入教育督导经费列支。
明列依据与办理记录核对
-/
def check_762e8b9b192b_16 : Rule :=
  ⟨"兼职督学因参加教育督导工作产生的交通、食宿、劳务等费用，", .record, .rule, "按照规定", "纳入教育督导经费列支"⟩
theorem rule_762e8b9b192b_16 (e : Evidence) :
    review check_762e8b9b192b_16 e = .matched ↔ confirmed check_762e8b9b192b_16 e :=
  matched_iff check_762e8b9b192b_16 e
example : tests check_762e8b9b192b_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会等有关社会团体和社会组织，按照各自职责，协助地方各级人民政府以及有关国家机关做好未成年人保护工作，
明列依据与办理记录核对
-/
def check_46d6ebc11c89_6 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会等有关社会团体和社会组织，", .record, .division, "按照各自职责", "协助地方各级人民政府以及有关国家机关做好未成年人保护工作"⟩
theorem rule_46d6ebc11c89_6 (e : Evidence) :
    review check_46d6ebc11c89_6 e = .matched ↔ confirmed check_46d6ebc11c89_6 e :=
  matched_iff check_46d6ebc11c89_6 e
example : tests check_46d6ebc11c89_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第十条（节选）　设区的市卫生健康行政部门、残疾人联合会共同确定的残疾评定定点医院，按照国家标准进行残疾类别、等级评定工作。
明列依据与办理记录核对
-/
def check_fa87354493a0_10 : Rule :=
  ⟨"设区的市卫生健康行政部门、残疾人联合会共同确定的残疾评定定点医院，", .record, .standard, "按照国家标准", "进行残疾类别、等级评定工作"⟩
theorem rule_fa87354493a0_10 (e : Evidence) :
    review check_fa87354493a0_10 e = .matched ↔ confirmed check_fa87354493a0_10 e :=
  matched_iff check_fa87354493a0_10 e
example : tests check_fa87354493a0_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二条（节选）　民用航空的安全、标准、航空运输、市场监管等行业管理按照法律、行政法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_7995fee0d640_2 : Rule :=
  ⟨"民用航空的安全、标准、航空运输、市场监管等行业管理", .record, .rule, "按照法律、行政法规和国家有关规定", "执行"⟩
theorem rule_7995fee0d640_2 (e : Evidence) :
    review check_7995fee0d640_2 e = .matched ↔ confirmed check_7995fee0d640_2 e :=
  matched_iff check_7995fee0d640_2 e
example : tests check_7995fee0d640_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门依据各自职责，做好水路交通运输相关工作。
明列依据与办理记录核对
-/
def check_cea0c0e1bcaa_5 : Rule :=
  ⟨"县级以上地方人民政府其他有关部门", .record, .division, "依据各自职责", "做好水路交通运输相关工作"⟩
theorem rule_cea0c0e1bcaa_5 (e : Evidence) :
    review check_cea0c0e1bcaa_5 e = .matched ↔ confirmed check_cea0c0e1bcaa_5 e :=
  matched_iff check_cea0c0e1bcaa_5 e
example : tests check_cea0c0e1bcaa_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第五条（节选）　发展改革、教育、民政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、卫生健康、数据、市场监管、税务、档案等有关部门和单位按照各自职责，为法律援助工作提供支持和保障。
明列依据与办理记录核对
-/
def check_32614bfcebe5_5 : Rule :=
  ⟨"发展改革、教育、民政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、卫生健康、数据、市场监管、税务、档案等有关部门和单位", .record, .division, "按照各自职责", "为法律援助工作提供支持和保障"⟩
theorem rule_32614bfcebe5_5 (e : Evidence) :
    review check_32614bfcebe5_5 e = .matched ↔ confirmed check_32614bfcebe5_5 e :=
  matched_iff check_32614bfcebe5_5 e
example : tests check_32614bfcebe5_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十二条（节选）　法律援助机构根据工作需要，综合考虑交通便利、公众需求等因素，
实际情况和需要核对
-/
def check_32614bfcebe5_12 : Rule :=
  ⟨"法律援助机构", .record, .need, "根据工作需要", "综合考虑交通便利、公众需求等因素"⟩
theorem rule_32614bfcebe5_12 (e : Evidence) :
    review check_32614bfcebe5_12 e = .matched ↔ confirmed check_32614bfcebe5_12 e :=
  matched_iff check_32614bfcebe5_12 e
example : tests check_32614bfcebe5_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十三条（节选）　总工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织结合自身职责和工作实际，向职工、未成年人、妇女、残疾人等特定群体提供与其特点和需求相适应的法律援助服务。
实际情况和需要核对
-/
def check_32614bfcebe5_13 : Rule :=
  ⟨"总工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .record, .circumstance, "结合自身职责和工作实际", "向职工、未成年人、妇女、残疾人等特定群体提供与其特点和需求相适应的法律援助服务"⟩
theorem rule_32614bfcebe5_13 (e : Evidence) :
    review check_32614bfcebe5_13 e = .matched ↔ confirmed check_32614bfcebe5_13 e :=
  matched_iff check_32614bfcebe5_13 e
example : tests check_32614bfcebe5_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第十七条（节选）　县级人民政府渔业渔政主管部门实施渔业港口经营许可的程序和期限，依照行政许可法的规定办理。
明列依据与办理记录核对
-/
def check_8b440ac3f355_17 : Rule :=
  ⟨"县级人民政府渔业渔政主管部门实施渔业港口经营许可的程序和期限，", .record, .rule, "依照行政许可法的规定", "办理"⟩
theorem rule_8b440ac3f355_17 (e : Evidence) :
    review check_8b440ac3f355_17 e = .matched ↔ confirmed check_8b440ac3f355_17 e :=
  matched_iff check_8b440ac3f355_17 e
example : tests check_8b440ac3f355_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第二十六条（节选）　学校、学前教育机构应当按照国家和省有关要求开设健康教育课程、开展健康教育活动，
明列依据与办理记录核对
-/
def check_2229c3ad0e74_26 : Rule :=
  ⟨"学校、学前教育机构", .duty, .requirement, "按照国家和省有关要求", "开设健康教育课程、开展健康教育活动"⟩
theorem rule_2229c3ad0e74_26 (e : Evidence) :
    review check_2229c3ad0e74_26 e = .matched ↔ confirmed check_2229c3ad0e74_26 e :=
  matched_iff check_2229c3ad0e74_26 e
example : tests check_2229c3ad0e74_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第三十一条（节选）　住宅电梯更新和改造所需资金的交存、管理和使用，按照《江苏省物业管理条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_0f7841316b79_31 : Rule :=
  ⟨"住宅电梯更新和改造所需资金的交存、管理和使用，", .record, .rule, "按照《江苏省物业管理条例》的有关规定", "执行"⟩
theorem rule_0f7841316b79_31 (e : Evidence) :
    review check_0f7841316b79_31 e = .matched ↔ confirmed check_0f7841316b79_31 e :=
  matched_iff check_0f7841316b79_31 e
example : tests check_0f7841316b79_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第五十二条（节选）　转基因植物品种的选育、试验、审定、生产经营、推广工作，依照国家有关法律、行政法规规定执行。
明列依据与办理记录核对
-/
def check_29db3561825c_52 : Rule :=
  ⟨"转基因植物品种的选育、试验、审定、生产经营、推广工作，", .record, .rule, "依照国家有关法律、行政法规规定", "执行"⟩
theorem rule_29db3561825c_52 (e : Evidence) :
    review check_29db3561825c_52 e = .matched ↔ confirmed check_29db3561825c_52 e :=
  matched_iff check_29db3561825c_52 e
example : tests check_29db3561825c_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十八条（节选）　设计单位项目负责人、施工单位项目经理、监理单位总监理工程师按照有关规定分别承担相应责任。
明列依据与办理记录核对
-/
def check_8714c60de370_18 : Rule :=
  ⟨"设计单位项目负责人、施工单位项目经理、监理单位总监理工程师", .record, .rule, "按照有关规定", "分别承担相应责任"⟩
theorem rule_8714c60de370_18 (e : Evidence) :
    review check_8714c60de370_18 e = .matched ↔ confirmed check_8714c60de370_18 e :=
  matched_iff check_8714c60de370_18 e
example : tests check_8714c60de370_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第三十五条（节选）　适当增加绩效工资总量，具体分配由学校按规定处理。
明列依据与办理记录核对
-/
def check_0b90049f13c7_35 : Rule :=
  ⟨"适当增加绩效工资总量，具体分配由学校", .record, .rule, "按规定", "处理"⟩
theorem rule_0b90049f13c7_35 (e : Evidence) :
    review check_0b90049f13c7_35 e = .matched ↔ confirmed check_0b90049f13c7_35 e :=
  matched_iff check_0b90049f13c7_35 e
example : tests check_0b90049f13c7_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十一条（节选）　行政机关依照相关法律、法规、规章规定，对公民、法人或者其他组织之间发生的与本机关履行行政管理职能有关的民事纠纷进行调解。
明列依据与办理记录核对
-/
def check_9058c6e11002_131 : Rule :=
  ⟨"行政机关", .record, .rule, "依照相关法律、法规、规章规定", "对公民、法人或者其他组织之间发生的与本机关履行行政管理职能有关的民事纠纷进行调解"⟩
theorem rule_9058c6e11002_131 (e : Evidence) :
    review check_9058c6e11002_131 e = .matched ↔ confirmed check_9058c6e11002_131 e :=
  matched_iff check_9058c6e11002_131 e
example : tests check_9058c6e11002_131 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十四条（节选）　省人民政府根据通榆河水质保护和优化产业结构、调整产业布局的需要，适时制定严于国家标准的水污染物排放地方标准，
实际情况和需要核对
-/
def check_0da37261e464_14 : Rule :=
  ⟨"省人民政府", .record, .need, "根据通榆河水质保护和优化产业结构、调整产业布局的需要", "适时制定严于国家标准的水污染物排放地方标准"⟩
theorem rule_0da37261e464_14 (e : Evidence) :
    review check_0da37261e464_14 e = .matched ↔ confirmed check_0da37261e464_14 e :=
  matched_iff check_0da37261e464_14 e
example : tests check_0da37261e464_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十八条（节选）　按照国家有关规定，利用大数据、云计算、卫星定位、人工智能等新一代信息技术整合配置运输资源，
明列依据与办理记录核对
-/
def check_11c787d5efb1_38 : Rule :=
  ⟨"", .record, .rule, "按照国家有关规定", "利用大数据、云计算、卫星定位、人工智能等新一代信息技术整合配置运输资源"⟩
theorem rule_11c787d5efb1_38 (e : Evidence) :
    review check_11c787d5efb1_38 e = .matched ↔ confirmed check_11c787d5efb1_38 e :=
  matched_iff check_11c787d5efb1_38 e
example : tests check_11c787d5efb1_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十一条（节选）　前三款规定的铁路线路安全保护区范围的划定权限和程序，依照国务院《铁路安全管理条例》规定执行。
明列依据与办理记录核对
-/
def check_3dd2126df802_21 : Rule :=
  ⟨"前三款规定的铁路线路安全保护区范围的划定权限和程序，", .record, .rule, "依照国务院《铁路安全管理条例》规定", "执行"⟩
theorem rule_3dd2126df802_21 (e : Evidence) :
    review check_3dd2126df802_21 e = .matched ↔ confirmed check_3dd2126df802_21 e :=
  matched_iff check_3dd2126df802_21 e
example : tests check_3dd2126df802_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第六条（节选）　县级以上地方人民政府住房城乡建设行政主管部门和其他有关部门按照各自的职责分工，在本级人民政府的领导下，
明列依据与办理记录核对
-/
def check_3744af96fb70_6 : Rule :=
  ⟨"县级以上地方人民政府住房城乡建设行政主管部门和其他有关部门", .record, .division, "按照各自的职责分工", "在本级人民政府的领导下"⟩
theorem rule_3744af96fb70_6 (e : Evidence) :
    review check_3744af96fb70_6 e = .matched ↔ confirmed check_3744af96fb70_6 e :=
  matched_iff check_3744af96fb70_6 e
example : tests check_3744af96fb70_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第六条（节选）　非税收入项目的设立、变更、取消、停止执行和执收标准的调整，按照法律、法规、规章、国务院和省人民政府及其财政、价格主管部门的规定执行。
明列依据与办理记录核对
-/
def check_77baf3d05e85_6 : Rule :=
  ⟨"非税收入项目的设立、变更、取消、停止执行和执收标准的调整，", .record, .rule, "按照法律、法规、规章、国务院和省人民政府及其财政、价格主管部门的规定", "执行"⟩
theorem rule_77baf3d05e85_6 (e : Evidence) :
    review check_77baf3d05e85_6 e = .matched ↔ confirmed check_77baf3d05e85_6 e :=
  matched_iff check_77baf3d05e85_6 e
example : tests check_77baf3d05e85_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第四条（节选）　设立风景名胜区按照国务院《风景名胜区条例》的规定执行。
明列依据与办理记录核对
-/
def check_2f536304f663_4 : Rule :=
  ⟨"设立风景名胜区", .record, .rule, "按照国务院《风景名胜区条例》的规定", "执行"⟩
theorem rule_2f536304f663_4 (e : Evidence) :
    review check_2f536304f663_4 e = .matched ↔ confirmed check_2f536304f663_4 e :=
  matched_iff check_2f536304f663_4 e
example : tests check_2f536304f663_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十条（节选）　风景名胜区规划的编制和审批，按照国务院《风景名胜区条例》的规定执行。
明列依据与办理记录核对
-/
def check_2f536304f663_10 : Rule :=
  ⟨"风景名胜区规划的编制和审批，", .record, .rule, "按照国务院《风景名胜区条例》的规定", "执行"⟩
theorem rule_2f536304f663_10 (e : Evidence) :
    review check_2f536304f663_10 e = .matched ↔ confirmed check_2f536304f663_10 e :=
  matched_iff check_2f536304f663_10 e
example : tests check_2f536304f663_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四条（节选）　食品生产经营者应当依照法律、法规、规章和食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_62d68ff1a1b0_4 : Rule :=
  ⟨"食品生产经营者", .duty, .standard, "依照法律、法规、规章和食品安全标准", "从事生产经营活动"⟩
theorem rule_62d68ff1a1b0_4 (e : Evidence) :
    review check_62d68ff1a1b0_4 e = .matched ↔ confirmed check_62d68ff1a1b0_4 e :=
  matched_iff check_62d68ff1a1b0_4 e
example : tests check_62d68ff1a1b0_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
