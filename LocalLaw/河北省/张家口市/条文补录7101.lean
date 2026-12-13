import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第一条（节选）　为了加强对张家口堡的保护、管理、展示和利用，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等有关法律法规，结合张家口堡实际，制定本条例。
并列立法目的与制定依据
-/
def check_31bb5a12b321_1 : Rule :=
  ⟨"加强对张家口堡的保护、管理、展示和利用", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等有关法律法规"), (some "结合张家口堡实际")⟩
theorem rule_31bb5a12b321_1 (e : Evidence) :
    review check_31bb5a12b321_1 e = .allSupported ↔ aligned check_31bb5a12b321_1 e :=
  allSupported_iff check_31bb5a12b321_1 e
example : tests check_31bb5a12b321_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第一条（节选）　为了减少吸烟造成的危害，保障公众身体健康，创造良好的公共环境，提升城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f76cb9b8cb10_1 : Rule :=
  ⟨"减少吸烟造成的危害", "保障公众身体健康", ["创造良好的公共环境", "提升城市文明水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f76cb9b8cb10_1 (e : Evidence) :
    review check_f76cb9b8cb10_1 e = .allSupported ↔ aligned check_f76cb9b8cb10_1 e :=
  allSupported_iff check_f76cb9b8cb10_1 e
example : tests check_f76cb9b8cb10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第一条（节选）　为了加强地下水管理和保护，促进地下水可持续利用，推进首都水源涵养功能区和生态环境支撑区建设，根据《中华人民共和国水法》《河北省地下水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbef9b900c60_1 : Rule :=
  ⟨"加强地下水管理和保护", "促进地下水可持续利用", ["推进首都水源涵养功能区和生态环境支撑区建设"], (some "根据《中华人民共和国水法》《河北省地下水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cbef9b900c60_1 (e : Evidence) :
    review check_cbef9b900c60_1 e = .allSupported ↔ aligned check_cbef9b900c60_1 e :=
  allSupported_iff check_cbef9b900c60_1 e
example : tests check_cbef9b900c60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、有序、文明、健康、宜居的城市环境，根据《城市市容和环境卫生管理条例》《河北省城市市容和环境卫生条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7241e41a0088_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、有序、文明、健康、宜居的城市环境", [], (some "根据《城市市容和环境卫生管理条例》《河北省城市市容和环境卫生条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7241e41a0088_1 (e : Evidence) :
    review check_7241e41a0088_1 e = .allSupported ↔ aligned check_7241e41a0088_1 e :=
  allSupported_iff check_7241e41a0088_1 e
example : tests check_7241e41a0088_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，根据《中华人民共和国安全生产法》、《河北省安全生产条例》、《河北省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6bddf5aebdfd_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国安全生产法》、《河北省安全生产条例》、《河北省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6bddf5aebdfd_1 (e : Evidence) :
    review check_6bddf5aebdfd_1 e = .allSupported ↔ aligned check_6bddf5aebdfd_1 e :=
  allSupported_iff check_6bddf5aebdfd_1 e
example : tests check_6bddf5aebdfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第一条（节选）　为了规范快递运营服务，维护用户、快递从业人员和快递企业的合法权益，促进快递业绿色、健康、可持续发展，根据《中华人民共和国邮政法》、《快递暂行条例》、《河北省邮政条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b7e3df0e11c_1 : Rule :=
  ⟨"规范快递运营服务", "维护用户、快递从业人员和快递企业的合法权益", ["促进快递业绿色、健康、可持续发展"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》、《河北省邮政条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_8b7e3df0e11c_1 (e : Evidence) :
    review check_8b7e3df0e11c_1 e = .allSupported ↔ aligned check_8b7e3df0e11c_1 e :=
  allSupported_iff check_8b7e3df0e11c_1 e
example : tests check_8b7e3df0e11c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第一条（节选）　为了加强无障碍设施建设管理，保障残疾人等社会成员平等参与社会生活，根据《无障碍环境建设条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d97ed1f1c34_1 : Rule :=
  ⟨"加强无障碍设施建设管理", "保障残疾人等社会成员平等参与社会生活", [], (some "根据《无障碍环境建设条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6d97ed1f1c34_1 (e : Evidence) :
    review check_6d97ed1f1c34_1 e = .allSupported ↔ aligned check_6d97ed1f1c34_1 e :=
  allSupported_iff check_6d97ed1f1c34_1 e
example : tests check_6d97ed1f1c34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第一条（节选）　为了加强机动车停车场的规划与建设，规范机动车停车场的使用与管理，改善停车环境和道路交通状况，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ffe1730425c_1 : Rule :=
  ⟨"加强机动车停车场的规划与建设", "规范机动车停车场的使用与管理", ["改善停车环境和道路交通状况"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7ffe1730425c_1 (e : Evidence) :
    review check_7ffe1730425c_1 e = .allSupported ↔ aligned check_7ffe1730425c_1 e :=
  allSupported_iff check_7ffe1730425c_1 e
example : tests check_7ffe1730425c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第一条（节选）　为了规范气候资源的保护和开发利用，加强张家口首都水源涵养功能区和生态环境支撑区建设，加快京张体育文化旅游带建设，推进张家口后奥运经济高质量发展，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《河北省气候资源保护和开发利用条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cdee6ecf3ff7_1 : Rule :=
  ⟨"规范气候资源的保护和开发利用", "加强张家口首都水源涵养功能区和生态环境支撑区建设", ["加快京张体育文化旅游带建设", "推进张家口后奥运经济高质量发展"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《河北省气候资源保护和开发利用条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cdee6ecf3ff7_1 (e : Evidence) :
    review check_cdee6ecf3ff7_1 e = .allSupported ↔ aligned check_cdee6ecf3ff7_1 e :=
  allSupported_iff check_cdee6ecf3ff7_1 e
example : tests check_cdee6ecf3ff7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第一条（节选）　为了加强城乡生活垃圾分类管理，改善人居环境，推进生态文明建设和经济社会高质量发展，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》《河北省城乡生活垃圾分类管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f51a4a674b7_1 : Rule :=
  ⟨"加强城乡生活垃圾分类管理", "改善人居环境", ["推进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》《河北省城乡生活垃圾分类管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_1f51a4a674b7_1 (e : Evidence) :
    review check_1f51a4a674b7_1 e = .allSupported ↔ aligned check_1f51a4a674b7_1 e :=
  allSupported_iff check_1f51a4a674b7_1 e
example : tests check_1f51a4a674b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第一条（节选）　为了保护草原、森林资源，维护公共利益，改善生态环境，根据《中华人民共和国草原法》、《中华人民共和国森林法》、《河北省封山育林条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0ec61b188f2_1 : Rule :=
  ⟨"保护草原、森林资源", "维护公共利益", ["改善生态环境"], (some "根据《中华人民共和国草原法》、《中华人民共和国森林法》、《河北省封山育林条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c0ec61b188f2_1 (e : Evidence) :
    review check_c0ec61b188f2_1 e = .allSupported ↔ aligned check_c0ec61b188f2_1 e :=
  allSupported_iff check_c0ec61b188f2_1 e
example : tests check_c0ec61b188f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
