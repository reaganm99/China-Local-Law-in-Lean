import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、有序、文明的城市环境，根据《城市市容和环境卫生管理条例》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc4cb7b49f83_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、有序、文明的城市环境", [], (some "根据《城市市容和环境卫生管理条例》等法律法规"), (some "结合实际")⟩
theorem rule_fc4cb7b49f83_1 (e : Evidence) :
    review check_fc4cb7b49f83_1 e = .allSupported ↔ aligned check_fc4cb7b49f83_1 e :=
  allSupported_iff check_fc4cb7b49f83_1 e
example : tests check_fc4cb7b49f83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定，结合常务委员会的工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_f515d6b96ae2_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会（以下简称常务委员会）议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定"), (some "结合常务委员会的工作实际")⟩
theorem rule_f515d6b96ae2_1 (e : Evidence) :
    review check_f515d6b96ae2_1 e = .allSupported ↔ aligned check_f515d6b96ae2_1 e :=
  allSupported_iff check_f515d6b96ae2_1 e
example : tests check_f515d6b96ae2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第一条（节选）　为了保障日喀则市人民代表大会依法行使职权，规范议事程序，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_64f67de40245_1 : Rule :=
  ⟨"保障日喀则市人民代表大会依法行使职权", "规范议事程序", ["提高议事质量和效率"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合本市实际")⟩
theorem rule_64f67de40245_1 (e : Evidence) :
    review check_64f67de40245_1 e = .allSupported ↔ aligned check_64f67de40245_1 e :=
  allSupported_iff check_64f67de40245_1 e
example : tests check_64f67de40245_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡建设，协调城乡空间布局，保护生态资源，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《西藏自治区城乡规划条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ad143170747_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡建设", ["协调城乡空间布局", "保护生态资源", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《西藏自治区城乡规划条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_0ad143170747_1 (e : Evidence) :
    review check_0ad143170747_1 e = .allSupported ↔ aligned check_0ad143170747_1 e :=
  allSupported_iff check_0ad143170747_1 e
example : tests check_0ad143170747_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第一条（节选）　为了加强城市公园管理，改善城市生态和人居环境，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_59fb2faa2dd2_1 : Rule :=
  ⟨"加强城市公园管理", "改善城市生态和人居环境", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_59fb2faa2dd2_1 (e : Evidence) :
    review check_59fb2faa2dd2_1 e = .allSupported ↔ aligned check_59fb2faa2dd2_1 e :=
  allSupported_iff check_59fb2faa2dd2_1 e
example : tests check_59fb2faa2dd2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第一条（节选）　为了进一步加强城市管理，提高公共服务水平，创造干净、整洁、有序、安全的城市环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1dd3474418d0_1 : Rule :=
  ⟨"进一步加强城市管理", "提高公共服务水平", ["创造干净、整洁、有序、安全的城市环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1dd3474418d0_1 (e : Evidence) :
    review check_1dd3474418d0_1 e = .allSupported ↔ aligned check_1dd3474418d0_1 e :=
  allSupported_iff check_1dd3474418d0_1 e
example : tests check_1dd3474418d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第一条（节选）　为了加强城镇供水用水管理，确保用水安全，保障城镇生活、生产用水和各项建设用水，维护供水用水双方的合法权益，建设节水型城镇，根据《城市供水条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce05725505c1_1 : Rule :=
  ⟨"加强城镇供水用水管理", "确保用水安全", ["保障城镇生活、生产用水和各项建设用水", "维护供水用水双方的合法权益", "建设节水型城镇"], (some "根据《城市供水条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ce05725505c1_1 (e : Evidence) :
    review check_ce05725505c1_1 e = .allSupported ↔ aligned check_ce05725505c1_1 e :=
  allSupported_iff check_ce05725505c1_1 e
example : tests check_ce05725505c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第一条（节选）　为了加强城镇排水与污水处理的管理，保障城镇排水与污水处理设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，保护环境，根据《城镇排水与污水处理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_923ae85274b8_1 : Rule :=
  ⟨"加强城镇排水与污水处理的管理", "保障城镇排水与污水处理设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "保护环境"], (some "根据《城镇排水与污水处理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_923ae85274b8_1 (e : Evidence) :
    review check_923ae85274b8_1 e = .allSupported ↔ aligned check_923ae85274b8_1 e :=
  allSupported_iff check_923ae85274b8_1 e
example : tests check_923ae85274b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人的合法权益，改善人民群众生活和工作环境，促进文明和谐社区建设，根据《中华人民共和国民法典》《物业管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6f896f333dd_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人的合法权益", ["改善人民群众生活和工作环境", "促进文明和谐社区建设"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_b6f896f333dd_1 (e : Evidence) :
    review check_b6f896f333dd_1 e = .allSupported ↔ aligned check_b6f896f333dd_1 e :=
  allSupported_iff check_b6f896f333dd_1 e
example : tests check_b6f896f333dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第一条（节选）　为了加强雅鲁藏布江流域生态保护和修复，促进资源合理高效利用，推进国家生态文明高地建设，促进人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b3688ca4533_1 : Rule :=
  ⟨"加强雅鲁藏布江流域生态保护和修复", "促进资源合理高效利用", ["推进国家生态文明高地建设", "促进人与自然和谐共生"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9b3688ca4533_1 (e : Evidence) :
    review check_9b3688ca4533_1 e = .allSupported ↔ aligned check_9b3688ca4533_1 e :=
  allSupported_iff check_9b3688ca4533_1 e
example : tests check_9b3688ca4533_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第一条（节选）　为了弘扬中华民族优秀传统文化，加强对非物质文化遗产保护，建立科学规范的非物质文化遗产保护传承机制，根据《中华人民共和国非物质文化遗产法》等法律法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_42c965811658_1 : Rule :=
  ⟨"弘扬中华民族优秀传统文化", "加强对非物质文化遗产保护", ["建立科学规范的非物质文化遗产保护传承机制"], (some "根据《中华人民共和国非物质文化遗产法》等法律法规的规定"), (some "结合实际")⟩
theorem rule_42c965811658_1 (e : Evidence) :
    review check_42c965811658_1 e = .allSupported ↔ aligned check_42c965811658_1 e :=
  allSupported_iff check_42c965811658_1 e
example : tests check_42c965811658_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
