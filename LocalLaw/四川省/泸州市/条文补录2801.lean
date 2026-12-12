import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十七条（节选）　市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见。
听取职责核对
-/
def check_27c17fb32b75_17 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见"⟩
theorem rule_27c17fb32b75_17 (e : Evidence) :
    review check_27c17fb32b75_17 e = .met ↔ fulfilled check_27c17fb32b75_17 e :=
  met_iff check_27c17fb32b75_17 e
example : tests check_27c17fb32b75_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第二十四条（节选）　广播、电视、报刊、网络等媒体应当加强基层社会治理网格化服务管理的宣传，
加强工作力度核对
-/
def check_d6dd2227706e_24 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "基层社会治理网格化服务管理的宣传"⟩
theorem rule_d6dd2227706e_24 (e : Evidence) :
    review check_d6dd2227706e_24 e = .met ↔ fulfilled check_d6dd2227706e_24 e :=
  met_iff check_d6dd2227706e_24 e
example : tests check_d6dd2227706e_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十六条（节选）　市、县（区）人民政府应当统筹推进康养旅游发展，
统筹推进职责核对
-/
def check_7794bf47bbd3_16 : Rule := ⟨"市、县（区）人民政府", .combined, "统筹推进", "康养旅游发展"⟩
theorem rule_7794bf47bbd3_16 (e : Evidence) :
    review check_7794bf47bbd3_16 e = .met ↔ fulfilled check_7794bf47bbd3_16 e :=
  met_iff check_7794bf47bbd3_16 e
example : tests check_7794bf47bbd3_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第十九条（节选）　市、县（区）人民政府应当会同本级精神文明建设委员会办事机构建立不文明行为重点治理清单制度。
会同职责核对
-/
def check_7271edafc76c_19 : Rule := ⟨"市、县（区）人民政府", .coordination, "会同", "本级精神文明建设委员会办事机构建立不文明行为重点治理清单制度"⟩
theorem rule_7271edafc76c_19 (e : Evidence) :
    review check_7271edafc76c_19 e = .met ↔ fulfilled check_7271edafc76c_19 e :=
  met_iff check_7271edafc76c_19 e
example : tests check_7271edafc76c_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十五条（节选）　学校和家庭应当加强青少年的文明行为习惯养成教育。
加强工作力度核对
-/
def check_7271edafc76c_25 : Rule := ⟨"学校和家庭", .strengthen, "加强", "青少年的文明行为习惯养成教育"⟩
theorem rule_7271edafc76c_25 (e : Evidence) :
    review check_7271edafc76c_25 e = .met ↔ fulfilled check_7271edafc76c_25 e :=
  met_iff check_7271edafc76c_25 e
example : tests check_7271edafc76c_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十五条（节选）　市、县（区）人民政府应当鼓励、支持物业服务与养老、托幼、托育等社区生活服务相结合，
鼓励支持职责核对
-/
def check_a28ed77b1bf1_25 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励、支持", "物业服务与养老、托幼、托育等社区生活服务相结合"⟩
theorem rule_a28ed77b1bf1_25 (e : Evidence) :
    review check_a28ed77b1bf1_25 e = .met ↔ fulfilled check_a28ed77b1bf1_25 e :=
  met_iff check_a28ed77b1bf1_25 e
example : tests check_a28ed77b1bf1_25 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十一条（节选）　白酒历史文化遗产专项保护规划应当征求特定区域内的居民意见，
征求职责核对
-/
def check_98c468a8704c_31 : Rule := ⟨"白酒历史文化遗产专项保护规划", .procedure, "征求", "特定区域内的居民意见"⟩
theorem rule_98c468a8704c_31 (e : Evidence) :
    review check_98c468a8704c_31 e = .met ↔ fulfilled check_98c468a8704c_31 e :=
  met_iff check_98c468a8704c_31 e
example : tests check_98c468a8704c_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十七条（节选）　市、县（区）人民政府应当统筹协调红色资源保护与经济社会发展，
统筹协调职责核对
-/
def check_4236045c0ac9_17 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹协调", "红色资源保护与经济社会发展"⟩
theorem rule_4236045c0ac9_17 (e : Evidence) :
    review check_4236045c0ac9_17 e = .met ↔ fulfilled check_4236045c0ac9_17 e :=
  met_iff check_4236045c0ac9_17 e
example : tests check_4236045c0ac9_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十六条（节选）　市、县（区）人民政府应当统筹规划红色文化品牌建设，
统筹职责核对
-/
def check_4236045c0ac9_36 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "规划红色文化品牌建设"⟩
theorem rule_4236045c0ac9_36 (e : Evidence) :
    review check_4236045c0ac9_36 e = .met ↔ fulfilled check_4236045c0ac9_36 e :=
  met_iff check_4236045c0ac9_36 e
example : tests check_4236045c0ac9_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
