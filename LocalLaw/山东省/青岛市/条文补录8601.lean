import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十九条（节选）　价格主管部门应当定期向社会公开所监测商品和服务的平均价格水平等监测信息，但属于国家秘密、商业秘密的除外。
义务事项明示除外核对
-/
def check_daec50664faf_29 : Rule :=
  ⟨"价格主管部门", .duty, "定期向社会公开所监测商品和服务的平均价格水平等监测信息", "属于国家秘密、商业秘密的"⟩
theorem rule_daec50664faf_29 (e : Evidence) :
    (review check_daec50664faf_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_daec50664faf_29.exception = .yes) ∧
    (review check_daec50664faf_29 e = ordinary check_daec50664faf_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_daec50664faf_29.exception = .no ∧ e.happened check_daec50664faf_29.action = .yes) :=
  ⟨exception_iff check_daec50664faf_29 e, main_iff check_daec50664faf_29 e⟩
example : tests check_daec50664faf_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十九条（节选）　除因安全防护另有要求外，体育文化场馆等公共建筑配建的停车场应当全天向社会开放；
义务事项明示除外核对
-/
def check_709e18a77cb9_39 : Rule :=
  ⟨"体育文化场馆等公共建筑配建的停车场", .duty, "全天向社会开放", "因安全防护另有要求"⟩
theorem rule_709e18a77cb9_39 (e : Evidence) :
    (review check_709e18a77cb9_39 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_709e18a77cb9_39.exception = .yes) ∧
    (review check_709e18a77cb9_39 e = ordinary check_709e18a77cb9_39.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_709e18a77cb9_39.exception = .no ∧ e.happened check_709e18a77cb9_39.action = .yes) :=
  ⟨exception_iff check_709e18a77cb9_39 e, main_iff check_709e18a77cb9_39 e⟩
example : tests check_709e18a77cb9_39 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第十三条（节选）　禁止在领海基点周围一千米范围内从事工程建设以及其他可能改变该区域地形、地貌的活动，但有利于领海基点保护的活动除外。
禁止事项明示除外核对
-/
def check_73d64131dfb5_13 : Rule :=
  ⟨"", .ban, "在领海基点周围一千米范围内从事工程建设以及其他可能改变该区域地形、地貌的活动", "有利于领海基点保护的活动"⟩
theorem rule_73d64131dfb5_13 (e : Evidence) :
    (review check_73d64131dfb5_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_73d64131dfb5_13.exception = .yes) ∧
    (review check_73d64131dfb5_13 e = ordinary check_73d64131dfb5_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_73d64131dfb5_13.exception = .no ∧ e.happened check_73d64131dfb5_13.action = .yes) :=
  ⟨exception_iff check_73d64131dfb5_13 e, main_iff check_73d64131dfb5_13 e⟩
example : tests check_73d64131dfb5_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十四条（节选）　除根据公共利益或者国家安全需要收回海域使用权的外，原批准用海的人民政府应当依法批准续期。
义务事项明示除外核对
-/
def check_639bd327ba7c_14 : Rule :=
  ⟨"原批准用海的人民政府", .duty, "依法批准续期", "根据公共利益或者国家安全需要收回海域使用权的"⟩
theorem rule_639bd327ba7c_14 (e : Evidence) :
    (review check_639bd327ba7c_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_639bd327ba7c_14.exception = .yes) ∧
    (review check_639bd327ba7c_14 e = ordinary check_639bd327ba7c_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_639bd327ba7c_14.exception = .no ∧ e.happened check_639bd327ba7c_14.action = .yes) :=
  ⟨exception_iff check_639bd327ba7c_14 e, main_iff check_639bd327ba7c_14 e⟩
example : tests check_639bd327ba7c_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
