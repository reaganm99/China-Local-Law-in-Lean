import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十一条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员的代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_7790d977aa8b_51 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员的代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_7790d977aa8b_51 (e : Evidence) :
    review check_7790d977aa8b_51 e = .found ↔ (e check_7790d977aa8b_51).applicable = .yes ∧
      (documented check_7790d977aa8b_51 e check_7790d977aa8b_51.first ∨ documented check_7790d977aa8b_51 e check_7790d977aa8b_51.second) :=
  found_iff check_7790d977aa8b_51 e
example : tests check_7790d977aa8b_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第三十一条（节选）　兽医主管部门及其工作人员未依照第六条、第二十二条履行职责的，由其所在单位或者上级主管部门责令改正；
机关承办候选逐项核对
-/
def check_7d869faea8dd_31 : Rule :=
  ⟨"兽医主管部门及其工作人员未依照第六条、第二十二条履行职责的，", "其所在单位", "上级主管部门", "责令改正"⟩
theorem rule_7d869faea8dd_31 (e : Evidence) :
    review check_7d869faea8dd_31 e = .found ↔ (e check_7d869faea8dd_31).applicable = .yes ∧
      (documented check_7d869faea8dd_31 e check_7d869faea8dd_31.first ∨ documented check_7d869faea8dd_31 e check_7d869faea8dd_31.second) :=
  found_iff check_7d869faea8dd_31 e
example : tests check_7d869faea8dd_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第四十五条（节选）　违反本条例第二十九条第一款规定，在水库集水区域内建设化学制浆造纸、制革、酿造、染料、印染、电镀以及其他排放含磷、氮等污染物项目，其他各类建设项目和生产活动影响水库汇入水量或者污染水体的，由区人民政府或者江北新区管理机构责令限期拆除、关闭，
机关承办候选逐项核对
-/
def check_92795730f937_45 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，在水库集水区域内建设化学制浆造纸、制革、酿造、染料、印染、电镀以及其他排放含磷、氮等污染物项目，其他各类建设项目和生产活动影响水库汇入水量或者污染水体的，", "区人民政府", "江北新区管理机构", "责令限期拆除、关闭"⟩
theorem rule_92795730f937_45 (e : Evidence) :
    review check_92795730f937_45 e = .found ↔ (e check_92795730f937_45).applicable = .yes ∧
      (documented check_92795730f937_45 e check_92795730f937_45.first ∨ documented check_92795730f937_45 e check_92795730f937_45.second) :=
  found_iff check_92795730f937_45 e
example : tests check_92795730f937_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十三条（节选）　不可移动红色文化资源周边的道路、街区景观，由所在地的区人民政府或者江北新区管理机构进行环境综合整治。
机关承办候选逐项核对
-/
def check_95c5d8b0a110_23 : Rule :=
  ⟨"不可移动红色文化资源周边的道路、街区景观，", "所在地的区人民政府", "江北新区管理机构", "进行环境综合整治"⟩
theorem rule_95c5d8b0a110_23 (e : Evidence) :
    review check_95c5d8b0a110_23 e = .found ↔ (e check_95c5d8b0a110_23).applicable = .yes ∧
      (documented check_95c5d8b0a110_23 e check_95c5d8b0a110_23.first ∨ documented check_95c5d8b0a110_23 e check_95c5d8b0a110_23.second) :=
  found_iff check_95c5d8b0a110_23 e
example : tests check_95c5d8b0a110_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
